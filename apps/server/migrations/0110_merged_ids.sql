-- The ids that the folders of the shows merged into a show had then
-- (`tvdb:123456`, see `library::shows`). A folder that has another since was
-- corrected by its owner: it leaves the show it was merged into.
CREATE TABLE merged_ids (
    item_id INTEGER NOT NULL REFERENCES items(id) ON DELETE CASCADE,
    id      TEXT    NOT NULL,
    PRIMARY KEY (item_id, id)
) WITHOUT ROWID;
