-- Shows matched to the same title are one show now, as movies are (see
-- `library::merge`), and those that fixing its match let go are kept apart
-- from it in the same table.
ALTER TABLE movies_apart RENAME TO titles_apart;
DROP INDEX movies_apart_item;
CREATE INDEX titles_apart_item ON titles_apart(item_id);
