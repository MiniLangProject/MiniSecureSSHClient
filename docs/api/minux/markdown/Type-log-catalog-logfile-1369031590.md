# `log.catalog.LogFile`

[Home](README.md) · [Source file](File-src-log-catalog-ml-1455983475.md)

<a id="struct-struct-log-catalog-logfile-struct-logfile-src-log-catalog-ml-506521390"></a>
## LogFile

```ml
struct LogFile
```

Metadata for a session log discovered in the log directory.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L20)

## Members

<a id="field-field-log-catalog-logfile-id-id-src-log-catalog-ml-538935762"></a>
### id

```ml
id
```

Session identifier derived from the log filename.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L22)

<a id="field-field-log-catalog-logfile-path-path-src-log-catalog-ml-650335178"></a>
### path

```ml
path
```

Filesystem path to the encrypted log.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L24)

<a id="field-field-log-catalog-logfile-profileid-profileid-src-log-catalog-ml-1842514684"></a>
### profileId

```ml
profileId
```

Profile number inferred from the name, zero if unknown.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L26)

<a id="field-field-log-catalog-logfile-size-size-src-log-catalog-ml-400798642"></a>
### size

```ml
size
```

Encrypted file length in bytes.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L30)

<a id="field-field-log-catalog-logfile-started-started-src-log-catalog-ml-231627228"></a>
### started

```ml
started
```

Session start time in milliseconds since the Unix epoch.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/log/catalog.ml#L28)
