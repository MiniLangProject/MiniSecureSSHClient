// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package log.passwordchange

import log.sessionlog as sessionlog
import std.crypto as crypto
import std.fs as fs
import std.io.file as file
import std.string as str
import storage.keys as keys
import storage.sqlite as sqlite
import vault.vault as vault

function _logPath(directory, id)
  if typeof(id) != "string" or len(id) == 0 then return error(4850, "missing log id") end if
  for each c in bytes(id)
    digit = c >= 48 and c <= 57
    upper = c >= 65 and c <= 90
    lower = c >= 97 and c <= 122
    if not digit and not upper and not lower and c != 45 and c != 95 then
      return error(4850, "invalid log id")
    end if
  end for
  return file.joinPath(directory, id + ".mslog")
end function

function _checkLog(v, id, path)
  reader = sessionlog.openReader(v, id, path)
  result = try(sessionlog.nextEntry(reader))
  try(sessionlog.closeReader(reader))
  if typeof(result) == "error" then return result end if
  return true
end function

// Once the journal is visible, the vault uses the new key. A missing stage
// can only be cleared after the installed log opens under that key.
function recover(v, directory)
  while true
    row = sqlite.queryRow(v.db, "select session_id from log_replacements limit 1", [])
    if row is void then return true end if
    id = row[0]
    path = _logPath(directory, id)
    staged = path + ".rekey"
    if file.fileExists(staged) then
      _checkLog(v, id, staged)
      file.atomicMove(staged, path, true)
    else
      _checkLog(v, id, path)
    end if
    sqlite.run(v.db, "delete from log_replacements where session_id = ?", [id])
  end while
end function

function _stage(v, directory, plan)
  if not file.directoryExists(directory) then return error(4850, "log directory is unavailable") end if
  for each name in fs.listDir(directory)
    if str.endsWith(name, ".mslog") then
      id = str.substr(name, 0, len(name) - 6)
      path = _logPath(directory, id)
      sessionlog.rekey(v, id, path, path + ".rekey", plan.newKey, plan.newSalt)
      sqlite.run(v.db, "insert into log_replacements (session_id) values (?)", [id])
    end if
  end for
  return true
end function

function _commit(v, directory, plan)
  _stage(v, directory, plan)
  vault.rekeyProfileSecrets(v, plan)
  keys.rekey(v, plan)
  vault.rekeyMeta(v, plan)
  return vault.rekeyCommit(v, plan)
end function

// The encrypted replacements are flushed before SQLite commits the verifier
// and journal. The caller then invokes recover, also safe on the next launch.
function change(v, directory, current, fresh)
  recover(v, directory)
  plan = vault.planPasswordChange(v, current, fresh)
  started = try(vault.rekeyStart(v))
  if typeof(started) == "error" then
    crypto.secureZero(plan.newKey)
    return started
  end if
  result = try(_commit(v, directory, plan))
  if typeof(result) == "error" then
    vault.rekeyAbort(v)
    crypto.secureZero(plan.newKey)
    return result
  end if
  return true
end function
