package com.onenative.barksrc.screens

import com.onenative.barksrc.support.*
import androidx.lifecycle.viewModelScope
import android.net.Uri as URL
import java.util.Date
import java.util.UUID
import kotlinx.coroutines.flow.*
import kotlinx.coroutines.channels.awaitClose
import kotlinx.coroutines.launch

class MarkdownParser(val configuration: Configuration = Configuration.default) {
    fun parse(markdown: String): NSAttributedString {
        val document = Document(parsing = markdown)
        var walker = AttributedStringWalker(configuration = configuration)
        walker.visit(document)
        return walker.attributedString
    }
    data class Configuration(val baseFont: UIFont = UIFont.preferredFont(ofSize = 14), val baseColor: UIColor = BKColor.grey.darken4, val linkColor: UIColor = BKColor.blue.base, val codeTextColor: UIColor = BKColor.blue.base, val codeBackgroundColor: UIColor = BKColor.grey.lighten4, val codeBlockTextColor: UIColor = BKColor.grey.darken4, val quoteColor: UIColor = BKColor.grey.base) {
        companion object {
            val default = Configuration()
            val clear = Configuration(baseFont = UIFont.preferredFont(ofSize = 14), baseColor = UIColor.black, linkColor = UIColor.blue, codeTextColor = UIColor.blue, codeBackgroundColor = UIColor.clear, codeBlockTextColor = UIColor.black, quoteColor = UIColor.gray)
        }
    }
}

data class AttributedStringWalker(val configuration: MarkdownParser.Configuration, var attributes: MutableMap<NSAttributedString.Key, Any> = mutableMapOf(), var listStack: MutableList<ListStackTuple> = mutableListOf()) : MarkupWalker {
    val attributedString = NSMutableAttributedString()
    override fun visitDocument(document: Document) {
        for (child in document.children) {
            visit(child)
        }
    }
    override fun visitParagraph(paragraph: Paragraph) {
        if (attributedString.length > 0 && !(paragraph.parent is ListItem) && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
        }
        for (child in paragraph.children) {
            visit(child)
        }
    }
    override fun visitText(text: Text) {
        attributedString.append(NSAttributedString(string = text.string, attributes = attributes))
    }
    override fun visitStrong(strong: Strong) {
        val originalAttributes = attributes
        try {
            val originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?: configuration.baseFont
            attributes[NSAttributedString.Key.font] = originalFont.bold()
            for (child in strong.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitEmphasis(emphasis: Emphasis) {
        val originalAttributes = attributes
        try {
            val originalFont = attributes[NSAttributedString.Key.font] as? UIFont ?: configuration.baseFont
            attributes[NSAttributedString.Key.font] = originalFont.italic()
            for (child in emphasis.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitStrikethrough(strikethrough: Strikethrough) {
        val originalAttributes = attributes
        try {
            attributes[NSAttributedString.Key.strikethroughStyle] = NSUnderlineStyle.single.rawValue
            for (child in strikethrough.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitLink(link: Link) {
        val originalAttributes = attributes
        try {
            attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
            attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
            run {
                val destination = link.destination
                if (destination != null) {
                    attributes[NSAttributedString.Key.link] = destination
                }
            }
            for (child in link.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitInlineCode(inlineCode: InlineCode) {
        var currentAttributes = attributes
        currentAttributes[NSAttributedString.Key.font] = UIFont.monospacedSystemFont(ofSize = configuration.baseFont.pointSize, weight = UIFont.Weight.regular)
        currentAttributes[NSAttributedString.Key.foregroundColor] = configuration.codeTextColor
        currentAttributes[NSAttributedString.Key.backgroundColor] = configuration.codeBackgroundColor
        attributedString.append(NSAttributedString(string = inlineCode.code, attributes = currentAttributes))
    }
    override fun visitCodeBlock(codeBlock: CodeBlock) {
        if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
        }
        var currentAttributes = attributes
        currentAttributes[NSAttributedString.Key.font] = UIFont.monospacedSystemFont(ofSize = configuration.baseFont.pointSize, weight = UIFont.Weight.regular)
        currentAttributes[NSAttributedString.Key.foregroundColor] = configuration.codeBlockTextColor
        currentAttributes[NSAttributedString.Key.backgroundColor] = configuration.codeBackgroundColor
        attributedString.append(NSAttributedString(string = codeBlock.code, attributes = currentAttributes))
        attributedString.append(NSAttributedString(string = "\n", attributes = mapOf(NSAttributedString.Key.font to configuration.baseFont)))
    }
    override fun visitHeading(heading: Heading) {
        if (attributedString.length > 0 && !attributedString.string.hasSuffix("\n\n")) {
            attributedString.append(NSAttributedString(string = "\n\n", attributes = attributes))
        }
        val originalAttributes = attributes
        try {
            val level = heading.level
            var size = configuration.baseFont.pointSize
            var weight = UIFont.Weight.bold
            when (level) {
                1 -> {
                    size += 6
                    weight = UIFont.Weight.heavy
                }
                2 -> {
                    size += 4
                    weight = UIFont.Weight.bold
                }
                3 -> {
                    size += 2
                    weight = UIFont.Weight.semibold
                }
                else -> {
                }
            }
            attributes[NSAttributedString.Key.font] = UIFont.systemFont(ofSize = size, weight = weight)
            for (child in heading.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitBlockQuote(blockQuote: BlockQuote) {
        if (attributedString.length > 0) {
            attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
        }
        val originalAttributes = attributes
        try {
            attributes[NSAttributedString.Key.foregroundColor] = configuration.quoteColor
            val paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.firstLineHeadIndent = 10
            paragraphStyle.headIndent = 10
            attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
            for (child in blockQuote.children) {
                visit(child)
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitOrderedList(orderedList: OrderedList) {
        if (attributedString.length > 0 && listStack.isEmpty()) {
            attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
        }
        listStack.add(ListStackTuple(type = AttributedStringWalker.ListType.ordered, index = Int(orderedList.startIndex)))
        for (child in orderedList.children) {
            visit(child)
        }
        listStack.removeLast()
    }
    override fun visitUnorderedList(unorderedList: UnorderedList) {
        if (attributedString.length > 0 && listStack.isEmpty()) {
            attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
        }
        listStack.add(ListStackTuple(type = AttributedStringWalker.ListType.unordered, index = 0))
        for (child in unorderedList.children) {
            visit(child)
        }
        listStack.removeLast()
    }
    override fun visitListItem(listItem: ListItem) {
        val originalAttributes = attributes
        try {
            val level = (listStack.count - 1).toFloat()
            val indent: CGFloat = 20f
            val baseIndent = level * indent
            val paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.firstLineHeadIndent = baseIndent
            paragraphStyle.headIndent = baseIndent + indent
            paragraphStyle.paragraphSpacingBefore = 4
            attributes[NSAttributedString.Key.paragraphStyle] = paragraphStyle
            var prefix = ""
            run {
                val last = listStack.lastOrNull()
                if (last != null) {
                    if (last.type == AttributedStringWalker.ListType.ordered) {
                        prefix = "${last.index}. "
                    } else {
                        if (listItem.checkbox == null) {
                            prefix = "• "
                        }
                    }
                }
            }
            if (attributedString.length > 0) {
                attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
            }
            attributedString.append(NSAttributedString(string = "${prefix}", attributes = attributes))
            run {
                val checkbox = listItem.checkbox
                if (checkbox != null) {
                    val text = if (checkbox == ListItem.Checkbox.checked) "☑ " else "☐ "
                    attributedString.append(NSAttributedString(string = text, attributes = attributes))
                }
            }
            for (child in listItem.children) {
                visit(child)
            }
            if (!listStack.isEmpty()) {
                var last = listStack[listStack.count - 1]
                if (last.type == AttributedStringWalker.ListType.ordered) {
                    last.index += 1
                    listStack[listStack.count - 1] = last
                }
            }
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitImage(image: Image) {
        val originalAttributes = attributes
        try {
            attributes[NSAttributedString.Key.foregroundColor] = configuration.linkColor
            attributes[NSAttributedString.Key.underlineStyle] = NSUnderlineStyle.single.rawValue
            run {
                val source = image.source
                if (source != null) {
                    attributes[NSAttributedString.Key.link] = source
                }
            }
            val altText = if (image.plainText.isEmpty()) "image".localized else image.plainText
            attributedString.append(NSAttributedString(string = "[${altText}]", attributes = attributes))
        } finally {
            attributes = originalAttributes.toMutableMap()
        }
    }
    override fun visitSoftBreak(softBreak: SoftBreak) {
        attributedString.append(NSAttributedString(string = " ", attributes = attributes))
    }
    override fun visitLineBreak(lineBreak: LineBreak) {
        attributedString.append(NSAttributedString(string = "\n", attributes = attributes))
    }
    data class ListStackTuple(var type: ListType, var index: Int)
    enum class ListType {
        ordered,
        unordered
    }
    companion object {
        /** Swift `init(configuration: MarkdownParser.Configuration)`: the constructor is the memberwise one, so the init is a factory call sites spell the same way. */
        operator fun invoke(configuration: MarkdownParser.Configuration): AttributedStringWalker {
            val selfConfiguration: MarkdownParser.Configuration
            var selfAttributes: MutableMap<NSAttributedString.Key, Any>
            selfConfiguration = configuration
            selfAttributes = mapOf(NSAttributedString.Key.font to configuration.baseFont, NSAttributedString.Key.foregroundColor to configuration.baseColor).toMutableMap()
            return AttributedStringWalker(configuration = selfConfiguration, attributes = selfAttributes)
        }
    }
}

