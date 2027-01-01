// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
package log.passwordchange

import log.sessionlog as sessionlog
import std.crypto as crypto
import std.fs as fs
import std.io.file as file
import std.string as str
import std.threading as threading
import storage.keys as keys
import storage.sqlite as sqlite
import vault.vault as vault

// Resolve the encrypted session filename in the log directory.
// @param directory Directory containing the session log files.
// @param id Session identifier used to derive the log key.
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

// Read through an encrypted log to check that its entries can be opened.
// @param v Unlocked vault providing the database and session key material.
// @param id Session identifier used to derive the log key.
// @param path Path to the encrypted session log.
function _checkLog(v, id, path)
  reader = sessionlog.openReader(v, id, path)
  result = try(sessionlog.nextEntry(reader))
  try(sessionlog.closeReader(reader))
  if typeof(result) == "error" then return result end if
  return true
end function

// Once the journal is visible, the vault uses the new key. A missing stage
// can only be cleared after the installed log opens under that key.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
function _recoverBatch(v, directory)
  count = 0
  while count < 64
    row = sqlite.queryRow(v.db, "select session_id from log_replacements limit 1", [])
    if row is void then break end if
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
    count = count + 1
  end while
  sqlite.exec(v.db, "commit")
  return count
end function

// Tracks completion of pending log replacements after a password change.
struct Progress
  // Protects the progress counters shared with the UI.
  lock,
  // Number of replacements to complete.
  total = 0,
  // Number of replacements already processed.
  done = 0
end struct

// Allocate synchronized recovery counters initialized to zero.
function newProgress()
  return Progress(threading.Lock.new())
end function

// A crash can replay an entire batch. Already moved files are verified
// under the new key before the replay clears their journal entries.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param progress Optional counters updated as pending files are installed.
function recover(v, directory, progress = void)
  count = sqlite.queryRow(v.db, "select count(*) from log_replacements", [])
  if progress is not void then
    synchronized(progress.lock)
      progress.total = count[0]
    end synchronized
  end if
  while count[0] > 0
    sqlite.exec(v.db, "begin immediate")
    result = try(_recoverBatch(v, directory))
    if typeof(result) == "error" then
      try(sqlite.exec(v.db, "rollback"))
      return result
    end if
    if result == 0 then break end if
    count[0] = count[0] - result
    if progress is not void then
      synchronized(progress.lock)
        progress.done = progress.done + result
      end synchronized
    end if
  end while
  return true
end function

// Write re-encrypted log copies and register pending replacements in SQLite.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param plan Vault password change plan containing the replacement key and salt.
function _stage(v, directory, plan)
  if not file.directoryExists(directory) then return error(4850, "log directory is unavailable") end if
  for each name in fs.listDir(directory)
    if str.endsWith(name, ".mslog") and fs.isFile(file.joinPath(directory, name)) then
      id = str.substr(name, 0, len(name) - 6)
      path = _logPath(directory, id)
      sessionlog.rekey(v, id, path, path + ".rekey", plan.newKey, plan.newSalt)
      sqlite.run(v.db, "insert into log_replacements (session_id) values (?)", [id])
    end if
  end for
  return true
end function

// Stage logs and rotate stored secrets before committing the new vault key.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param plan Vault password change plan containing the replacement key and salt.
function _commit(v, directory, plan)
  _stage(v, directory, plan)
  vault.rekeyProfileSecrets(v, plan)
  keys.rekey(v, plan)
  vault.rekeyMeta(v, plan)
  return vault.rekeyCommit(v, plan)
end function

// The encrypted replacements are flushed before SQLite commits the verifier
// and journal. The caller then invokes recover, also safe on the next launch.
// @param v Unlocked vault providing the database and session key material.
// @param directory Directory containing the session log files.
// @param current Existing master password to verify.
// @param fresh New master password to apply.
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
