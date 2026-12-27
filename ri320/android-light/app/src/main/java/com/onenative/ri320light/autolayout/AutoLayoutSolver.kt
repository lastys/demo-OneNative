// onenative:generated-runtime
package com.onenative.ri320light.autolayout

/**
 * OneNative's Auto Layout emulation runtime (ADR 0019 tier 2): a Cassowary-style incremental simplex solver (the algorithm of Badros, Borning and Stuckey, in the
 * shape of the Kiwi solver) over linear equalities and inequalities with strengths, so UIKit's priorities, inequalities, multipliers and centre offsets are exact.
 * Plain Kotlin on purpose: it has no Android dependency, so its tests run on the JVM (tools/autolayout-runtime).
 */
class Variable(val name: String = "") {
    /** The solved value, set by [Solver.updateVariables]. */
    var value: Double = 0.0
    override fun toString() = if (name.isEmpty()) "v@${System.identityHashCode(this)}" else name
}

class Term(val variable: Variable, val coefficient: Double = 1.0)

/** A linear expression: the sum of its terms plus a constant. */
class Expression(val terms: List<Term> = emptyList(), val constant: Double = 0.0) {
    constructor(variable: Variable) : this(listOf(Term(variable)), 0.0)
    operator fun plus(other: Expression) = Expression(terms + other.terms, constant + other.constant)
    operator fun plus(value: Double) = Expression(terms, constant + value)
    operator fun minus(other: Expression) = this + other * -1.0
    operator fun minus(value: Double) = Expression(terms, constant - value)
    operator fun times(factor: Double) = Expression(terms.map { Term(it.variable, it.coefficient * factor) }, constant * factor)
}

operator fun Variable.plus(other: Variable) = Expression(this) + Expression(other)
operator fun Variable.plus(value: Double) = Expression(this) + value
operator fun Variable.minus(value: Double) = Expression(this) - value
operator fun Variable.times(factor: Double) = Expression(listOf(Term(this, factor)), 0.0)

enum class Relation { LessOrEqual, Equal, GreaterOrEqual }

/**
 * The strength of a constraint: [REQUIRED] must hold; a lower one is broken only to satisfy a higher one, and any number of the weaker are broken before a stronger one (the strengths
 * are a lexicographic order, as UIKit's priorities are). [ofPriorities] maps UIKit priorities (1..999) to strengths.
 */
object Strength {
    const val REQUIRED = 1_001_001_000.0 * 1_000_000.0
    const val STRONG = 1_000_000.0
    const val MEDIUM = 1_000.0
    const val WEAK = 1.0

    /**
     * Priority 1000 (or more) is required; each distinct lower priority present gets a band a thousand times above the one below it, so a higher priority always wins. With more than four
     * distinct priorities (a stack adds its own, 25 and 50, to a screen's) the bands are narrowed so that the highest stays below required and none two share a band: each is then
     * worth as many of the band below as the narrower factor says (at least ten).
     */
    fun ofPriorities(priorities: Collection<Double>): (Double) -> Double {
        val levels = priorities.filter { it < 1000.0 }.distinct().sorted()
        val factor = if (levels.size <= 4) 1000.0 else Math.pow(REQUIRED / 1000.0, 1.0 / levels.size).coerceAtLeast(10.0)
        return { priority ->
            if (priority >= 1000.0) REQUIRED
            else Math.pow(factor, (levels.indexOf(priority) + 1).toDouble()).coerceAtMost(REQUIRED / 1000.0)
        }
    }
}

class Constraint(val expression: Expression, val relation: Relation, val strength: Double = Strength.REQUIRED)

infix fun Expression.eq(other: Expression) = Constraint(this - other, Relation.Equal)
infix fun Expression.ge(other: Expression) = Constraint(this - other, Relation.GreaterOrEqual)
infix fun Expression.le(other: Expression) = Constraint(this - other, Relation.LessOrEqual)

class UnsatisfiableConstraintException(val constraint: Constraint) : RuntimeException("a required constraint cannot be satisfied")

class Solver {
    private enum class Kind { Invalid, External, Slack, Error, Dummy }
    private class Symbol(val kind: Kind)
    private class Tag(var marker: Symbol = INVALID, var other: Symbol = INVALID)

    private class Row(var constant: Double = 0.0) {
        val cells = LinkedHashMap<Symbol, Double>()
        constructor(other: Row) : this(other.constant) { cells.putAll(other.cells) }
        fun add(value: Double): Double { constant += value; return constant }
        fun insert(symbol: Symbol, coefficient: Double = 1.0) {
            val sum = (cells[symbol] ?: 0.0) + coefficient
            if (nearZero(sum)) cells.remove(symbol) else cells[symbol] = sum
        }
        fun insert(other: Row, coefficient: Double = 1.0) {
            constant += other.constant * coefficient
            for ((symbol, c) in other.cells) insert(symbol, c * coefficient)
        }
        fun remove(symbol: Symbol) { cells.remove(symbol) }
        fun reverseSign() { constant = -constant; for (k in cells.keys.toList()) cells[k] = -cells[k]!! }
        fun solveFor(symbol: Symbol) {
            val coefficient = -1.0 / cells.remove(symbol)!!
            constant *= coefficient
            for (k in cells.keys.toList()) cells[k] = cells[k]!! * coefficient
        }
        fun solveFor(lhs: Symbol, rhs: Symbol) { insert(lhs, -1.0); solveFor(rhs) }
        fun coefficientFor(symbol: Symbol) = cells[symbol] ?: 0.0
        fun substitute(symbol: Symbol, row: Row) {
            val coefficient = cells.remove(symbol) ?: return
            insert(row, coefficient)
        }
    }

    private val constraints = LinkedHashMap<Constraint, Tag>()
    private val rows = LinkedHashMap<Symbol, Row>()
    private val variables = LinkedHashMap<Variable, Symbol>()
    private var objective = Row()
    private var artificial: Row? = null

    fun addConstraint(constraint: Constraint) {
        check(!constraints.containsKey(constraint)) { "duplicate constraint" }
        val tag = Tag()
        val row = createRow(constraint, tag)
        var subject = chooseSubject(row, tag)
        if (subject.kind == Kind.Invalid && row.cells.keys.all { it.kind == Kind.Dummy }) {
            if (!nearZero(row.constant)) throw UnsatisfiableConstraintException(constraint)
            subject = tag.marker
        }
        if (subject.kind == Kind.Invalid) {
            if (!addWithArtificialVariable(row)) throw UnsatisfiableConstraintException(constraint)
        } else {
            row.solveFor(subject)
            substitute(subject, row)
            rows[subject] = row
        }
        constraints[constraint] = tag
        optimize(objective)
    }

    /** Copies each variable's solved value into [Variable.value]. */
    fun updateVariables() {
        for ((variable, symbol) in variables) variable.value = rows[symbol]?.constant ?: 0.0
    }

    private fun symbolFor(variable: Variable) = variables.getOrPut(variable) { Symbol(Kind.External) }

    private fun createRow(constraint: Constraint, tag: Tag): Row {
        val row = Row(constraint.expression.constant)
        for (term in constraint.expression.terms) {
            if (nearZero(term.coefficient)) continue
            val symbol = symbolFor(term.variable)
            val basic = rows[symbol]
            if (basic != null) row.insert(basic, term.coefficient) else row.insert(symbol, term.coefficient)
        }
        val required = constraint.strength >= Strength.REQUIRED
        when (constraint.relation) {
            Relation.LessOrEqual, Relation.GreaterOrEqual -> {
                val coefficient = if (constraint.relation == Relation.LessOrEqual) 1.0 else -1.0
                val slack = Symbol(Kind.Slack)
                tag.marker = slack
                row.insert(slack, coefficient)
                if (!required) {
                    val error = Symbol(Kind.Error)
                    tag.other = error
                    row.insert(error, -coefficient)
                    objective.insert(error, constraint.strength)
                }
            }
            Relation.Equal -> if (!required) {
                val plus = Symbol(Kind.Error)
                val minus = Symbol(Kind.Error)
                tag.marker = plus
                tag.other = minus
                row.insert(plus, -1.0)
                row.insert(minus, 1.0)
                objective.insert(plus, constraint.strength)
                objective.insert(minus, constraint.strength)
            } else {
                val dummy = Symbol(Kind.Dummy)
                tag.marker = dummy
                row.insert(dummy)
            }
        }
        if (row.constant < 0.0) row.reverseSign()
        return row
    }

    private fun chooseSubject(row: Row, tag: Tag): Symbol {
        for (symbol in row.cells.keys) if (symbol.kind == Kind.External) return symbol
        if ((tag.marker.kind == Kind.Slack || tag.marker.kind == Kind.Error) && row.coefficientFor(tag.marker) < 0.0) return tag.marker
        if ((tag.other.kind == Kind.Slack || tag.other.kind == Kind.Error) && row.coefficientFor(tag.other) < 0.0) return tag.other
        return INVALID
    }

    private fun addWithArtificialVariable(row: Row): Boolean {
        val art = Symbol(Kind.Slack)
        rows[art] = Row(row)
        artificial = Row(row)
        optimize(artificial!!)
        val success = nearZero(artificial!!.constant)
        artificial = null
        val found = rows.remove(art)
        if (found != null) {
            if (found.cells.isEmpty()) return success
            val entering = found.cells.keys.firstOrNull { it.kind == Kind.Slack || it.kind == Kind.Error } ?: return false
            found.solveFor(art, entering)
            substitute(entering, found)
            rows[entering] = found
        }
        for (r in rows.values) r.remove(art)
        objective.remove(art)
        return success
    }

    private fun substitute(symbol: Symbol, row: Row) {
        for (r in rows.values) r.substitute(symbol, row)
        objective.substitute(symbol, row)
        artificial?.substitute(symbol, row)
    }

    private fun optimize(target: Row) {
        while (true) {
            val entering = target.cells.entries.firstOrNull { it.key.kind != Kind.Dummy && it.value < 0.0 }?.key ?: return
            val leaving = leavingRow(entering) ?: throw IllegalStateException("the objective is unbounded")
            val row = rows.remove(leaving)!!
            row.solveFor(leaving, entering)
            substitute(entering, row)
            rows[entering] = row
        }
    }

    private fun leavingRow(entering: Symbol): Symbol? {
        var ratio = Double.MAX_VALUE
        var found: Symbol? = null
        for ((symbol, row) in rows) {
            if (symbol.kind == Kind.External) continue
            val coefficient = row.coefficientFor(entering)
            if (coefficient < 0.0) {
                val candidate = -row.constant / coefficient
                if (candidate < ratio) { ratio = candidate; found = symbol }
            }
        }
        return found
    }

    private companion object {
        val INVALID = Symbol(Kind.Invalid)
        fun nearZero(value: Double) = if (value < 0.0) -value < 1.0e-8 else value < 1.0e-8
    }
}
