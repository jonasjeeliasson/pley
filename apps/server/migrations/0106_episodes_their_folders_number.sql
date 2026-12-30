-- An episode whose file name gives no number now takes the one its own
-- folder gives (`Show.S01E02.720p-GROUP/show.102.mkv`). A `hinted` that no
-- `.plexmatch` file gives has the next scan put the files of episodes without
-- a number where they belong now, without reading them again, and clear it.
UPDATE media_files SET hinted = ''
WHERE hinted IS NULL AND item_id IN (SELECT id FROM items WHERE kind = 'episode' AND key LIKE 'episode:%:title:%');
