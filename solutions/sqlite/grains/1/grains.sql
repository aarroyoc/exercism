-- Schema: CREATE TABLE "grains" ("task" TEXT, "square" INT, "result" INT);
-- Task: update the grains table and set the result based on the task (and square fields).
UPDATE grains
SET result = POW(2, square - 1)
WHERE square > 0;

UPDATE grains
SET result = POW(2, 64) - 1
WHERE square = 0;