import Foundation
import PostgresNIO

// Versioned schema migrations. Each is SQL run in its own transaction, recorded in
// acro_schema_migrations. `migrate` holds a session advisory lock while it runs, so several
// servers starting at once apply each migration exactly once (the others wait, then find nothing
// to do). Append new migrations at the end; never edit one that has shipped.

public struct GameDatabaseMigration: Sendable {
    public var version: Int
    public var name: String
    public var sql: String
}

public enum GameDatabaseMigrations {
    /// The advisory lock key migrations hold ("ACRO" "DB14").
    public static let lockKey: Int64 = 0x4143_524F_4442_3134

    public static let all: [GameDatabaseMigration] = [
        GameDatabaseMigration(version: 1, name: "gameplay stores", sql: """
            CREATE TABLE acro_inventories (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                money bigint NOT NULL DEFAULT 0,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            -- Every item instance and who holds it ("inventory/<owner>", "buyback/<owner>"): the
            -- primary key makes it impossible to commit one instance in two places.
            CREATE TABLE acro_item_instances (
                id bigint PRIMARY KEY,
                holder text NOT NULL,
                item text NOT NULL,
                count integer NOT NULL CHECK (count > 0)
            );
            CREATE INDEX acro_item_instances_holder ON acro_item_instances (holder);
            CREATE INDEX acro_item_instances_item ON acro_item_instances (item);
            CREATE TABLE acro_quests (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_characters (
                owner text PRIMARY KEY,
                revision bigint NOT NULL,
                scene text NOT NULL DEFAULT '',
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now()
            );
            CREATE TABLE acro_records (
                kind text NOT NULL,
                key text NOT NULL,
                data jsonb NOT NULL,
                updated_at timestamptz NOT NULL DEFAULT now(),
                PRIMARY KEY (kind, key)
            );
            CREATE TABLE acro_counters (
                name text PRIMARY KEY,
                value bigint NOT NULL
            );
            INSERT INTO acro_counters (name, value) VALUES ('itemInstance', 1);
            -- One row per stored change (what, whose, which revision, why): the audit trail.
            CREATE TABLE acro_audit (
                id bigserial PRIMARY KEY,
                at timestamptz NOT NULL DEFAULT now(),
                kind text NOT NULL,
                holder text NOT NULL,
                revision bigint,
                reason text NOT NULL
            );
            CREATE INDEX acro_audit_holder ON acro_audit (holder, id);
            """),
    ]

    public static var latest: Int { all.map(\.version).max() ?? 0 }

    /// The applied versions (empty for a new database).
    public static func applied(_ db: GameDatabase) throws -> [Int] {
        try db.query("""
            CREATE TABLE IF NOT EXISTS acro_schema_migrations (
                version integer PRIMARY KEY, name text NOT NULL, applied_at timestamptz NOT NULL DEFAULT now())
            """)
        return try db.query("SELECT version FROM acro_schema_migrations ORDER BY version").map { try Int($0.decode(Int32.self)) }
    }

    /// Applies every migration not applied yet, under the advisory lock. Returns the versions it applied.
    @discardableResult
    public static func migrate(_ db: GameDatabase) throws -> [Int] {
        try db.query("SELECT pg_advisory_lock(\(lockKey))")
        defer { _ = try? db.query("SELECT pg_advisory_unlock(\(lockKey))") }
        let done = Set(try applied(db))
        var ran: [Int] = []
        for migration in all.sorted(by: { $0.version < $1.version }) where !done.contains(migration.version) {
            do {
                try db.transaction { db in
                    for statement in statements(migration.sql) { try db.query(PostgresQuery(unsafeSQL: statement)) }
                    try db.query("INSERT INTO acro_schema_migrations (version, name) VALUES (\(Int32(migration.version)), \(migration.name))")
                }
            } catch {
                throw GameDatabaseError("migration \(migration.version) (\(migration.name)) failed: \(GameDatabase.describe(error))")
            }
            ran.append(migration.version)
        }
        return ran
    }

    /// A migration's statements. PostgresNIO runs one statement per query (the extended protocol),
    /// so migrations are split at semicolons: they must not contain one inside a string, comment or body.
    static func statements(_ sql: String) -> [String] {
        sql.split(separator: ";").map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }.filter { fragment in
            fragment.split(separator: "\n").contains { !$0.trimmingCharacters(in: .whitespaces).hasPrefix("--") && !$0.trimmingCharacters(in: .whitespaces).isEmpty }
        }
    }

    /// The schema version (the highest applied), or 0.
    public static func version(_ db: GameDatabase) throws -> Int { try applied(db).max() ?? 0 }
}
