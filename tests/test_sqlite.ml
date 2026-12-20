/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Storage binding smoke test. Usage: test_sqlite.exe <database path>
import storage.sqlite as sqlite
import std.bytes as b

function expect(condition, label)
  if condition then
    print "[OK]   " + label
  else
    print "[FAIL] " + label
    return error(1, label)
  end if
end function

function main(args)
  if len(args) < 1 then return error(1, "usage: test_sqlite.exe <database path>") end if
  path = args[0]
  db = sqlite.open(path)
  sqlite.exec(db, "drop table if exists sample")
  sqlite.exec(db, "create table sample (id integer primary key, name text not null, payload blob)")

  id = sqlite.run(db, "insert into sample(name, payload) values(?, ?)", ["alpha", b.fromHex("00ff10")])
  expect(id == 101, "insert returns done")
  expect(sqlite.changes(db) == 1, "changes reports one row")
  inserted = sqlite.lastInsertId(db)
  expect(inserted == 1, "last insert id is 1")

  row = sqlite.queryRow(db, "select id, name, payload from sample where id = ?", [inserted])
  expect(typeof(row) == "array", "select returns a row")
  expect(row[0] == 1, "integer column")
  expect(row[1] == "alpha", "text column")
  expect(typeof(row[2]) == "bytes", "blob column type")
  expect(b.toHex(row[2]) == "00FF10" or b.toHex(row[2]) == "00ff10", "blob column content")

  missing = sqlite.queryRow(db, "select id from sample where id = ?", [999])
  expect(typeof(missing) == "void", "missing row returns void")

  sqlite.run(db, "update sample set name = ? where id = ?", ["beta", inserted])
  row = sqlite.queryRow(db, "select name from sample", [])
  expect(row[0] == "beta", "update is visible")

  sqlite.run(db, "delete from sample where id = ?", [inserted])
  expect(sqlite.changes(db) == 1, "delete reports one row")
  row = sqlite.queryRow(db, "select count(*) from sample", [])
  expect(row[0] == 0, "table is empty")

  long = ""
  for i = 1 to 400
    long = long + "x"
  end for
  sqlite.run(db, "insert into sample(name) values(?)", [long])
  row = sqlite.queryRow(db, "select length(name) from sample", [])
  expect(row[0] == 400, "long text survives")

  sqlite.run(db, "delete from sample", [])
  sqlite.close(db)
  print "sqlite binding: all checks passed"
  return 0
end function
