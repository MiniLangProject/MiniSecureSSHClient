# SPDX-License-Identifier: Apache-2.0
"""Run the Windows client against a disposable vault and exercise native drop-downs.

Usage: py tools/verify-profile-dropdowns.py path/to/msssh.exe
The test never connects to the profile or changes the real vault.
"""
from ctypes import (WINFUNCTYPE, WinDLL, byref, c_size_t, c_ssize_t, cast,
                    create_unicode_buffer, sizeof, Structure, c_void_p)
from ctypes.wintypes import BOOL, HWND, DWORD, RECT, UINT
from pathlib import Path
import os
import secrets
import subprocess
import sys
import tempfile
import time

if sys.platform != "win32":
    raise SystemExit("This GUI check needs the Windows desktop.")

ui = WinDLL("user32")
enum_callback = WINFUNCTYPE(BOOL, HWND, c_ssize_t)
ui.SendMessageW.argtypes = [HWND, UINT, c_size_t, c_ssize_t]
ui.SendMessageW.restype = c_ssize_t
ui.GetWindowRect.argtypes = [HWND, c_void_p]
ui.GetClientRect.argtypes = [HWND, c_void_p]
ui.GetComboBoxInfo.argtypes = [HWND, c_void_p]
ui.PostMessageW.argtypes = [HWND, UINT, c_size_t, c_ssize_t]


class ComboInfo(Structure):
    _fields_ = [("size", DWORD), ("field", RECT), ("arrow", RECT),
                ("state", DWORD), ("combo", HWND), ("edit", HWND), ("popup", HWND)]


def wait_for(get, label):
    until = time.monotonic() + 12
    while time.monotonic() < until:
        result = get()
        if result:
            return result
        time.sleep(0.08)
    raise RuntimeError("Timed out waiting for " + label)


def caption(hwnd, kind=False):
    buf = create_unicode_buffer(256)
    fn = ui.GetClassNameW if kind else ui.GetWindowTextW
    fn(HWND(hwnd), buf, len(buf))
    return buf.value


def windows(pid, parent=None):
    results = []

    @enum_callback
    def visit(handle, unused):
        owner = DWORD()
        ui.GetWindowThreadProcessId(HWND(handle), byref(owner))
        if owner.value == pid and ui.IsWindowVisible(HWND(handle)):
            results.append(handle)
        return True

    if parent:
        ui.EnumChildWindows(HWND(parent), visit, 0)
    else:
        ui.EnumWindows(visit, 0)
    return results


def rect(handle, client=False):
    r = RECT()
    assert (ui.GetClientRect if client else ui.GetWindowRect)(handle, byref(r))
    return r


def click(handle, x=None, y=None):
    r = rect(handle, True)
    point = ((r.bottom // 2 if y is None else y) << 16) | (r.right // 2 if x is None else x)
    ui.SendMessageW(handle, 0x201, 1, point)
    ui.SendMessageW(handle, 0x202, 0, point)
    time.sleep(0.12)


def text(handle, value):
    data = create_unicode_buffer(value)
    assert ui.SendMessageW(handle, 12, 0, cast(data, c_void_p).value)


def select(combo, index, label):
    # Test the actual arrow and list. Setting CB_SETCURSEL alone also succeeds
    # on a broken combo with a zero-pixel popup.
    info = ComboInfo()
    info.size = sizeof(info)
    assert ui.GetComboBoxInfo(combo, byref(info))
    count = ui.SendMessageW(combo, 0x146, 0, 0)
    item = ui.SendMessageW(combo, 0x154, 0, 0)
    assert 0 <= index < count and item > 0, (label, index, count)
    click(combo, (info.arrow.left + info.arrow.right) // 2)
    height = rect(info.popup, True).bottom
    print(label, count, "items,", height, "px,", item, "px per row", flush=True)
    assert ui.SendMessageW(combo, 0x157, 0, 0) and ui.IsWindowVisible(HWND(info.popup)), label
    assert height >= min(count, 4) * item, (label, height)
    if count > height // item:
        ui.SendMessageW(combo, 0x15C, index, 0)  # CB_SETTOPINDEX
    first = ui.SendMessageW(combo, 0x15B, 0, 0)  # CB_GETTOPINDEX
    assert 0 <= index - first < height // item, (label, first, index)
    click(info.popup, 30, (index - first) * item + item // 2)
    assert not ui.SendMessageW(combo, 0x157, 0, 0), label
    assert ui.SendMessageW(combo, 0x147, 0, 0) == index, label


def exercise(pid):
    def form(title):
        return wait_for(lambda: next((h for h in windows(pid) if caption(h) == title), None), title)

    def controls(parent, kind):
        return sorted([h for h in windows(pid, parent) if caption(h, True).lower() == kind],
                      key=lambda h: (rect(h).top, rect(h).left))

    def press(parent, title):
        button = wait_for(lambda: next((h for h in windows(pid, parent) if caption(h) == title), None), title)
        click(button)

    unlock = form("MiniSecureSSHClient entsperren")
    press(unlock, "Entsperren")
    create = form("Neuen Tresor anlegen")
    phrase = secrets.token_hex(18)
    edits = controls(create, "edit")
    assert len(edits) == 2
    for field in edits:
        text(field, phrase)
    press(create, "Anlegen")
    main = wait_for(lambda: next((h for h in windows(pid)
                    if caption(h).startswith("MiniSecureSSHClient ") and ui.IsWindowEnabled(HWND(h))), None), "main")
    press(main, "SSH-Schlüssel")
    keys = form("SSH-Schlüssel")
    press(keys, "Neuer Schlüssel")
    new = form("Neuer Schlüssel")
    text(controls(new, "edit")[0], "Local test")
    select(controls(new, "combobox")[0], 1, "key algorithm")
    press(new, "OK")
    wait_for(lambda: ui.IsWindowEnabled(HWND(keys)), "key creation")
    time.sleep(.45)
    press(keys, "Schließen")
    press(main, "Neues Profil")
    profile = form("Neues Profil")
    fields = controls(profile, "edit")
    for field, value in zip(fields[:4], ("Local test", "127.0.0.1", "22", "example")):
        text(field, value)
    choices = controls(profile, "combobox")
    assert len(choices) == 4
    expected = [1, 1, 1, 2]
    for combo, index, label in zip(choices, expected, ("login", "SSH key", "sudo", "confirmation")):
        select(combo, index, label)
    press(profile, "Speichern")
    wait_for(lambda: not ui.IsWindowVisible(HWND(profile)), "save")
    press(main, "Bearbeiten")
    profile = form("Profil bearbeiten")
    choices = controls(profile, "combobox")
    assert [ui.SendMessageW(c, 0x147, 0, 0) for c in choices] == expected
    print("PASS saved choices restored")
    for combo, index, label in zip(choices, (0, 0, 2, 3), ("login", "SSH key", "sudo", "confirmation")):
        select(combo, index, "edit " + label)
    # Escape should close the open list without dismissing the modal editor.
    before = ui.SendMessageW(choices[2], 0x147, 0, 0)
    click(choices[2], rect(choices[2], True).right - 10)
    assert ui.SendMessageW(choices[2], 0x157, 0, 0)
    ui.PostMessageW(choices[2], 0x100, 0x1B, 0)
    wait_for(lambda: not ui.SendMessageW(choices[2], 0x157, 0, 0), "Escape")
    assert ui.IsWindowVisible(HWND(profile))
    assert ui.SendMessageW(choices[2], 0x147, 0, 0) == before
    print("PASS Escape closes only the open list")
    press(profile, "Abbrechen")
    press(main, "Einstellungen")
    settings = form("Einstellungen")
    choices = controls(settings, "combobox")
    assert len(choices) == 5
    for number, combo in enumerate(choices):
        select(combo, ui.SendMessageW(combo, 0x146, 0, 0) - 1, "settings " + str(number))
    press(settings, "Abbrechen")
    print("PASS profile and settings drop-downs")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="msssh-combo-") as root:
        app_data = Path(root) / "MiniSecureSSHClient"
        app_data.mkdir()
        (app_data / "language.txt").write_text("de", encoding="utf-8")
        app = subprocess.Popen([str(Path(sys.argv[1]).resolve())], env=dict(os.environ, APPDATA=root))
        try:
            exercise(app.pid)
        finally:
            if app.poll() is None:
                app.terminate()
            app.wait(timeout=5)
