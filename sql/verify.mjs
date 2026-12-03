import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';

const read = name => readFileSync(new URL(name, import.meta.url), 'utf8');
const expectations = new Map([
  ['SQL-01', [[103, 4597], [104, 1099]]],
  ['SQL-02', [['BACKPACK', 1, 2999], ['BIKE-LIGHT', 1, 999]]],
  ['SQL-03', [[4, 'Lee']]],
  ['SQL-04', [['cancelled', 1], ['completed', 4], ['pending', 1]]],
  ['SQL-05', [['Alex', 2], ['Maya', 2]]],
  ['SQL-06', [['2026-11-01', 3998], ['2026-11-02', 5696], ['2026-11-03', 4999]]],
  ['SQL-07', [[104, 1099, 999, 100]]],
  ['SQL-08', [[105, 'pending']]],
  ['SQL-09', [['BACKPACK', 2, 1], ['BIKE-LIGHT', 2, 1], ['ONESIE', 2, 1], ['JACKET', 1, 2]]],
  ['SQL-10', [[1, 106, 'completed'], [2, 104, 'completed'], [3, 105, 'pending']]],
  ['SQL-11', [[3, 'Sam']]],
  ['SQL-12', [[14693, 14593]]],
]);

const queries = read('queries.sql').trim().split(/(?=^-- SQL-\d{2} \|)/m);
assert.equal(queries.length, expectations.size, 'All documented queries must be accounted for');

const db = new DatabaseSync(':memory:');
try {
  db.exec(read('setup.sql'));
  const results = queries.map(query => {
    const id = query.match(/^-- (SQL-\d{2})/)[1];
    assert.ok(expectations.has(id), 'Missing or duplicate expected rows for ' + id);
    const rows = db.prepare(query).all();
    assert.deepEqual(rows.map(Object.values), expectations.get(id), id);
    expectations.delete(id);
    return { id, status: 'PASS', rows };
  });
  assert.equal(expectations.size, 0);
  console.log(JSON.stringify({
    sqlite: db.prepare('SELECT sqlite_version() AS version').get().version,
    results
  }, null, 2));
} finally {
  db.close();
}
