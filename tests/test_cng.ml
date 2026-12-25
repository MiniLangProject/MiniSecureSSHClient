/*
Copyright 2026 Nils Kopal

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

http://www.apache.org/licenses/LICENSE-2.0
*/

// Known-answer tests for the CNG primitives that the SSH key file formats use.

import std.bytes as b
import std.encoding.hex as hex
import crypto.cngfile as cngfile

function _eq(actual, expected)
  if typeof(actual) != "bytes" then return false end if
  if actual == expected then return true end if
  return hex.encode(actual) == hex.encode(expected)
end function

function _report(name, ok, actual)
  if ok then
    print("PASS " + name)
    return 0
  end if
  print("FAIL " + name + " got " + hex.encode(actual))
  return 1
end function

function main(args)
  failures = 0
  sha = cngfile.sha1(bytes("abc"))
  failures = failures + _report("sha1(abc)", _eq(sha, hex.decode("a9993e364706816aba3e25717850c26c9cd0d89d")), sha)

  empty = cngfile.sha1(bytes(""))
  failures = failures + _report("sha1(empty)", _eq(empty, hex.decode("da39a3ee5e6b4b0d3255bfef95601890afd80709")), empty)

  mac = cngfile.hmacSha1(bytes("key"), bytes("The quick brown fox jumps over the lazy dog"))
  failures = failures + _report("hmac-sha1(key)", _eq(mac, hex.decode("de7c9b85b8b78aa6bc8a7a36f70a90701c9db4d9")), mac)

  derived = cngfile.pbkdf2("SHA256", bytes("password"), bytes("salt"), 1, 32)
  failures = failures + _report("pbkdf2-sha256-1", _eq(derived, hex.decode("120fb6cffcf8b32c43e7225256c4f837a86548c92ccc35480805987cb70be17b")), derived)

  derived2 = cngfile.pbkdf2("SHA1", bytes("password"), bytes("salt"), 1, 20)
  failures = failures + _report("pbkdf2-sha1-1", _eq(derived2, hex.decode("0c60c80f961f0e71f3a9b524af6012062fe037a6")), derived2)

  key = hex.decode("603deb1015ca71be2b73aef0857d77811f352c073b6108d72d9810a30914dff4")
  iv = hex.decode("000102030405060708090a0b0c0d0e0f")
  plain = hex.decode("6bc1bee22e409f96e93d7e117393172aae2d8a571e03ac9c9eb76fac45af8e51")
  cipher = cngfile.aesCbc(true, key, iv, plain)
  failures = failures + _report("aes-256-cbc-encrypt", _eq(cipher, hex.decode("f58c4c04d6e5f1ba779eabfb5f7bfbd69cfc4e967edb808d679f777bc6702c7d")), cipher)
  back = cngfile.aesCbc(false, key, iv, cipher)
  failures = failures + _report("aes-256-cbc-decrypt", _eq(back, plain), back)

  if failures == 0 then
    print("ALL PASS")
  else
    print("FAILURES " + failures)
  end if
  return 0
end function
