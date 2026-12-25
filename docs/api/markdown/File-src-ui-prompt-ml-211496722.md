# `src/ui/prompt.ml`

[Home](README.md) · [Files](Files.md)

Package: [`ui.prompt`](Package-ui-prompt-1308742373.md)

Reachable from entry: **yes**

## Imports

- `i18n.ml` → [src/i18n.ml](File-src-i18n-ml-1091605221.md)
- `MiniGuiLib/minigui.ml` as `MiniGui` → `../MiniLangCompilerOptimization/MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `std/bytes.ml` as `b` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerOptimization/MiniLangCompilerML/std/time.ml` — external dependency
- `ui/button.ml` as `button` → [src/ui/button.ml](File-src-ui-button-ml-376236744.md)

## Declarations

<a id="global-global-ui-prompt-classnamebytes-classnamebytes-src-ui-prompt-ml-682458183"></a>
### _classNameBytes

```ml
_classNameBytes
```

UTF-16 buffer that holds the prompt class name.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L246)

<a id="global-global-ui-prompt-classregistered-classregistered-src-ui-prompt-ml-950064917"></a>
### _classRegistered

```ml
_classRegistered
```

True once the prompt window class is registered.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L244)

<a id="global-global-ui-prompt-editprocptr-editprocptr-src-ui-prompt-ml-817450461"></a>
### _editProcPtr

```ml
_editProcPtr
```

Address of the prompt edit-field window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L250)

<a id="global-global-ui-prompt-procptr-procptr-src-ui-prompt-ml-125672565"></a>
### _procPtr

```ml
_procPtr
```

Address of the prompt window procedure.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L248)

<a id="global-global-ui-prompt-states-states-src-ui-prompt-ml-1263902539"></a>
### _states

```ml
_states
```

State of the open prompt dialogs, in creation order.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L242)

<a id="function-function-ui-prompt-ask-function-ask-app-owner-title-prompt-password-true-src-ui-prompt-ml-1078118027"></a>
### ask

```ml
function ask(app, owner, title, prompt, password = true)
```

Shows the modal prompt and returns the entered text ("" when cancelled). Enter confirms, Esc cancels; the buttons work as well.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | The GUI application object. |
| `owner` | `dynamic` | — | Handle of the owning window. |
| `title` | `dynamic` | — | The dialog or tab title. |
| `prompt` | `dynamic` | — | The prompt text. |
| `password` | `dynamic` | `true` | The password value. |


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/ui/prompt.ml#L491)

- [ui.prompt.Prompt](Type-ui-prompt-prompt-625579583.md) — struct
