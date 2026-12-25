# `src/ui/unlock.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.unlock`](Package-ui-unlock-286264551.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)

## Declarations

<a id="global-global-ui-unlock-classnamebytes-classnamebytes-src-ui-unlock-ml-1705162987"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the unlock class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L255)

<a id="global-global-ui-unlock-classregistered-classregistered-src-ui-unlock-ml-1748001113"></a>
### _classRegistered

```ml
_classRegistered
```

True once the unlock window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L253)

<a id="global-global-ui-unlock-editprocptr-editprocptr-src-ui-unlock-ml-1625921289"></a>
### _editProcPtr

```ml
_editProcPtr
```

Address of the unlock password field procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L259)

<a id="global-global-ui-unlock-procptr-procptr-src-ui-unlock-ml-1617867169"></a>
### _procPtr

```ml
_procPtr
```

Address of the unlock window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L257)

<a id="function-function-ui-unlock-ask-function-ask-app-owner-createmode-title-hint-errortext-oktext-src-ui-unlock-ml-304539603"></a>
### ask

```ml
function ask(app, owner, createMode, title, hint, errorText, okText)
```

Shows the dark unlock window modally and returns [confirmed, first, second].

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `createMode` | `dynamic` | — | True for the create-vault dialog. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `hint` | `dynamic` | — | The input hint. |
| `errorText` | `dynamic` | — | Error text shown on failure. |
| `okText` | `dynamic` | — | Caption of the confirmation button. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/unlock.ml#L532)

- [ui.unlock.Unlock](Type-ui-unlock-unlock-1816705395.md) — struct
