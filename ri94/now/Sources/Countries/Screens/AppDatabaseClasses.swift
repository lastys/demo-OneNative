import Foundation

class AppDatabase: Hashable {
    static func == (lhs: AppDatabase, rhs: AppDatabase) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var configurations: [ModelConfiguration] = []
    static var instance: AppDatabase? = nil

    init() {
    }

    // from AppDatabase.get
    static func get(_ context: Any?) -> AppDatabase {
        // declined (no iOS form): `AppDatabase::class.java` has no iOS counterpart. The Swift that was here:
        // instance ?? synchronized(this) {
        // instance ?? Room.databaseBuilder(context.applicationContext, AppDatabase::class.java, "app.db")
        // .openHelperFactory(StoreMigration.factory(AppDatabase::class.java, StoreMigration.Model(
        // defaults: ["dbmodel_country.translations": "{}"],
        // references: ["dbmodel_countrydetails_currencies.ownerKey": "dbmodel_countrydetails", "dbmodel_countrydetails_currencies.targetKey": "dbmodel_currency", "dbmodel_countrydetails_neighbors.ownerKey": "dbmodel_countrydetails", "dbmodel_countrydetails_neighbors.targetKey": "dbmodel_country"],
        // )))
        // .build().also { instance = $0 }
        // }
        // 
        fatalError("declined (no iOS form): AppDatabase::class.java")
    }
}

final class Schema: Hashable {
    static func == (lhs: Schema, rhs: Schema) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var models: [KClass<*>]
    var version: Version?

    init(models: [KClass<*>] = [], version: Version? = nil) {
        self.models = models
        self.version = version
    }

    init(_ models: [KClass<*>], _ version: Version?) {
        self.models = models
        self.version = version
    }
}

final class ModelConfiguration: Hashable {
    static func == (lhs: ModelConfiguration, rhs: ModelConfiguration) -> Bool { lhs === rhs }
    func hash(into hasher: inout Hasher) { hasher.combine(ObjectIdentifier(self)) }

    var name: String?
    var schema: Schema?
    var isStoredInMemoryOnly: Bool

    init(name: String? = nil, schema: Schema? = nil, isStoredInMemoryOnly: Bool = false) {
        self.name = name
        self.schema = schema
        self.isStoredInMemoryOnly = isStoredInMemoryOnly
    }

    init(_ name: String?, _ schema: Schema?, _ isStoredInMemoryOnly: Bool) {
        self.name = name
        self.schema = schema
        self.isStoredInMemoryOnly = isStoredInMemoryOnly
    }
}

