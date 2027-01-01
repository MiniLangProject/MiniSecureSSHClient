// Copyright 2027 Nils Kopal
// SPDX-License-Identifier: Apache-2.0
// Portable smoke test with disposable identities and no files in the vault.
import std.bytes as b
import std.crypto.ed25519 as ed
import crypto.keyformats as formats
import ssh.clientkey as keys
import ssh.keyexport as encode
import ssh.keyimport as decode
import ssh.keyfile as keyfile

function check(text, password, blob)
  imported = decode.parse(bytes(text), password)
  if not b.equals(imported.publicBlob, blob) then return error(1, "Public key changed") end if
  message = bytes("test transcript")
  signature = formats.signEd(imported.privateKey, message)
  if not ed.verify(imported.publicKey, message, signature) then return error(1, "Ed25519 verification failed") end if
  keyfile.close(imported)
  return 0
end function

function main(args)
  pair = keys.generateEd("temporary")
  password = "disposable test phrase"
  check(encode.openssh(pair, "", password), password, pair.publicBlob)
  print "PASS encrypted OpenSSH"
  check(encode.ppk3(pair, "fixture", password), password, pair.publicBlob)
  print "PASS encrypted PPK v3"
  check(encode.ppk3(pair), "", pair.publicBlob)
  print "PASS unencrypted PPK v3"
  keys.close(pair)
  ec = keys.generate("P-256")
  for each text in [encode.openssh(ec, "fixture", password), encode.ppk3(ec, "fixture", password)]
    restored = decode.parse(bytes(text), password)
    if not b.equals(restored.publicBlob, ec.publicBlob) then return error(1, "P-256 public key changed") end if
    keyfile.close(restored)
  end for
  keys.close(ec)
  print "PASS P-256 protected OpenSSH and PPK v3"
  return 0
end function
