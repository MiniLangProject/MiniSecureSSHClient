# `app.update.UpdateInfo`

[Home](README.md) · [Source file](File-src-app-update-ml-1118156502.md)

<a id="struct-struct-app-update-updateinfo-struct-updateinfo-src-app-update-ml-788465948"></a>
## UpdateInfo

```ml
struct UpdateInfo
```

Release metadata and the asset selected for this platform.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L137)

## Members

<a id="field-field-app-update-updateinfo-assetname-assetname-src-app-update-ml-1463276291"></a>
### assetName

```ml
assetName
```

Matching package filename, empty when no usable asset was found.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L141)

<a id="field-field-app-update-updateinfo-digest-digest-src-app-update-ml-434634587"></a>
### digest

```ml
digest
```

Normalized SHA-256 checksum of the selected package.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L143)

<a id="field-field-app-update-updateinfo-htmlurl-htmlurl-src-app-update-ml-973637999"></a>
### htmlUrl

```ml
htmlUrl
```

Canonical release page built from the repository and validated tag.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L145)

<a id="field-field-app-update-updateinfo-version-version-src-app-update-ml-1588756955"></a>
### version

```ml
version
```

Release version with the tag prefix removed.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/app/update.ml#L139)
