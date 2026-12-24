-- Development-only browser inference state. One locked row serializes queue mutations across workers.
CREATE TABLE browser_ollama_state (
    id TINYINT UNSIGNED NOT NULL PRIMARY KEY,
    payload JSON NOT NULL
) ENGINE=InnoDB;
INSERT INTO browser_ollama_state (id, payload) VALUES (1, JSON_OBJECT('configs', JSON_OBJECT(), 'jobs', JSON_OBJECT()));
