class_name DbService
extends Control

var _db = null
func _ready():
    var db = SQLite.new()
    db.foreign_keys = true
    db.path = "user://data.db"
    db.open_db()
    _db = db
    _init_db()

func _init_db() -> void:
    var q = "CREATE TABLE IF NOT EXISTS category (
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        name CHAR(255)UNIQUE NOT NULL
    );

    CREATE TABLE IF NOT EXISTS macro(
        id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
        id_category INTEGER REFERENCES category(id)NOT NULL,
        name CHAR(255)NOT NULL,
        rolls TEXT NOT NULL
    ); "

    var success = _db.query(q)
    if !success:
        print_debug("db init failure")

func insert_category(cat: CategoryData) -> CategoryData:
    var q = "INSERT INTO category(name) VALUES(?) RETURNING *"
    var q_p = [cat.name]
    var s = _db.query_with_bindings(q, q_p)
    if !s:
        print_debug("error inserting category")
        return null

    cat.id = _db.query_result_by_reference[0]["id"] as int

    if cat.macros.size() > 0:
        insert_macros(cat.id, cat.macros)
    return cat

func insert_macros(cat_id: int, macros: Array[MacroData]) -> void:
    for m in macros:
        _db.insert_row("macro", {
            "id_category": cat_id,
            "name": m.name,
            "rolls": JSON.stringify(m.rolls),
        })

func get_macros(cat_id: int) -> Array[MacroData]:
    var q: String = "id_category = " + String.num(cat_id)
    var rows = _db.select_rows("macro", q, ["id", "name", "rolls"])
    if rows.size() == 0: return []

    var result: Array[MacroData] = []
    for r in rows:
        var rolls = JSON.parse_string(r.rolls) as Dictionary
        var i = MacroData.new(cat_id, r.name, rolls)
        i.id = r.id
        result.push_back(i)

    return result

func get_categories() -> Array[CategoryData]:
    var rows = _db.select_rows("category", "", ["id", "name"])
    if rows.size() == 0: return []

    var result: Array[CategoryData] = []
    for r in rows:
        var i = CategoryData.new(r.name)
        i.id = r.id
        result.push_back(i)

    return result

func get_category(cat_id: int) -> CategoryData:
    var q = "SELECT id,name FROM category WHERE id = ?"
    var q_p = [String.num(cat_id)]
    var s = _db.query_with_bindings(q, q_p)
    if !s:
        print_debug("error getting category")
        return null

    if _db.query_result_by_reference.size() == 0:
        return null

    var cat = CategoryData.new(_db.query_result_by_reference[0]["name"], _db.query_result_by_reference[0]["id"] as int)
    var ms = get_macros(cat.id)
    cat.macros = ms
    return cat

func _upsert_macros(cat_id: int, macros: Array[MacroData]) -> Array[MacroData]:
    delete_macros(cat_id)
    for m in macros:
        var q = "INSERT INTO macro(id_category, name, rolls)
            VALUES( ? , ? , ? )
            RETURNING * ; "
        var param_bindings = [String.num(m.id_category), m.name, JSON.stringify(m.rolls)]
        _db.query_with_bindings(q, param_bindings)
    return macros

func update_category(cat: CategoryData) -> CategoryData:
    var q = "UPDATE category SET name=? WHERE id = ? RETURNING *"
    var q_p = [cat.name, String.num(cat.id)]
    var s = _db.query_with_bindings(q, q_p)
    if !s:
        print_debug("error updating category")
        return null

    if _db.query_result_by_reference.size() == 0:
        print("could not update category")
        return null

    cat.id = _db.query_result_by_reference[0]["id"] as int
    cat.name = _db.query_result_by_reference[0]["name"]
    _upsert_macros(cat.id, cat.macros)
    return cat

func delete_macros(cat_id: int) -> void:
    var q = "DELETE FROM macro WHERE id_category = " + String.num(cat_id)
    var s = _db.query(q)
    if !s:
        print_debug("error deleting macros")

func delete_category(cat_id: int) -> void:
    delete_macros(cat_id)
    var q = "DELETE FROM category WHERE id = " + String.num(cat_id)
    var s = _db.query(q)
    if !s:
        print_debug("error deleting category")
