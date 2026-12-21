package com.onenative.ri26.screens

val AppDatabase.Companion.stub: AppDatabase
    get() = appModelContainer(inMemoryOnly = true, isStub = true)
val AppDatabase.isStub: Boolean
    get() = configurations.firstOrNull()?.name == "stub"
fun AppDatabase.Companion.appModelContainer(inMemoryOnly: Boolean = false, isStub: Boolean = false): AppDatabase {
    val schema = Schema.appSchema
    val modelConfiguration = ModelConfiguration(if (isStub) "stub" else null, schema = schema, isStoredInMemoryOnly = inMemoryOnly)
    return ModelContainer(schema, configurations = listOf(modelConfiguration))
}

