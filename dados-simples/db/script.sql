CREATE TABLE IF NOT EXISTS category (
    id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    name CHAR(255) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS macro (
    id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL,
    id_category INTEGER REFERENCES category(id) NOT NULL,
    name CHAR(255) NOT NULL,
    rolls TEXT NOT NULL,
);

INSERT INTO macro(id, id_category, name, rolls) VALUES (x,y,z)
    ON CONFLICT(id) DO UPDATE SET id_category=excluded.id_category, name=excluded.name, rolls=excluded.rolls