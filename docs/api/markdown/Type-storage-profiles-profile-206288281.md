# `storage.profiles.Profile`

[Home](README.md) · [Source file](File-src-storage-profiles-ml-1275066173.md)

<a id="struct-struct-storage-profiles-profile-struct-profile-src-storage-profiles-ml-309864548"></a>
## Profile

```ml
struct Profile
```

Connection profile with target, auth method, notes, sudo policy and last connection data.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L21)

## Members

<a id="field-field-storage-profiles-profile-agentfingerprint-agentfingerprint-src-storage-profiles-ml-1665020065"></a>
### agentFingerprint

```ml
agentFingerprint
```

Public fingerprint of the specific locally managed SSH agent identity.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L57)

<a id="field-field-storage-profiles-profile-authmethod-authmethod-src-storage-profiles-ml-757605413"></a>
### authMethod

```ml
authMethod
```

Authentication method: "password" or "publickey".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L33)

<a id="field-field-storage-profiles-profile-createdat-createdat-src-storage-profiles-ml-250274619"></a>
### createdAt

```ml
createdAt
```

Unix time in milliseconds when the profile was inserted.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L45)

<a id="field-field-storage-profiles-profile-host-host-src-storage-profiles-ml-2086102163"></a>
### host

```ml
host
```

Host name or IP address of the SSH server.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L27)

<a id="field-field-storage-profiles-profile-hostfingerprint-hostfingerprint-src-storage-profiles-ml-1355136679"></a>
### hostFingerprint

```ml
hostFingerprint
```

SHA-256 fingerprint of the verified host key, or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L55)

<a id="field-field-storage-profiles-profile-id-id-src-storage-profiles-ml-1512508041"></a>
### id

```ml
id
```

Integer primary key of the profile row.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L23)

<a id="field-field-storage-profiles-profile-keyid-keyid-src-storage-profiles-ml-887605007"></a>
### keyId

```ml
keyId
```

ssh_keys id for publickey profiles, void for password profiles.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L35)

<a id="field-field-storage-profiles-profile-lastconnectedat-lastconnectedat-src-storage-profiles-ml-349809063"></a>
### lastConnectedAt

```ml
lastConnectedAt
```

Unix time in milliseconds of the last successful connect, or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L49)

<a id="field-field-storage-profiles-profile-name-name-src-storage-profiles-ml-364359029"></a>
### name

```ml
name
```

Unique display name chosen by the user.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L25)

<a id="field-field-storage-profiles-profile-notes-notes-src-storage-profiles-ml-1342322791"></a>
### notes

```ml
notes
```

Free-text notes that contain no secret material.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L37)

<a id="field-field-storage-profiles-profile-osid-osid-src-storage-profiles-ml-160802989"></a>
### osId

```ml
osId
```

Detected server OS identifier such as "debian", or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L51)

<a id="field-field-storage-profiles-profile-osname-osname-src-storage-profiles-ml-1196329637"></a>
### osName

```ml
osName
```

Human-readable detected server OS name, or void.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L53)

<a id="field-field-storage-profiles-profile-port-port-src-storage-profiles-ml-250404349"></a>
### port

```ml
port
```

TCP port of the SSH service.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L29)

<a id="field-field-storage-profiles-profile-sudoallowlist-sudoallowlist-src-storage-profiles-ml-1911524999"></a>
### sudoAllowlist

```ml
sudoAllowlist
```

Comma-separated commands allowed without a fresh approval.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L41)

<a id="field-field-storage-profiles-profile-sudomode-sudomode-src-storage-profiles-ml-1985139415"></a>
### sudoMode

```ml
sudoMode
```

Sudo delegation mode: "manual", "assist" or "nopasswd".


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L39)

<a id="field-field-storage-profiles-profile-sudowindowseconds-sudowindowseconds-src-storage-profiles-ml-1574743943"></a>
### sudoWindowSeconds

```ml
sudoWindowSeconds
```

Seconds an approval stays valid; 0 disables the window.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L43)

<a id="field-field-storage-profiles-profile-updatedat-updatedat-src-storage-profiles-ml-1973892751"></a>
### updatedAt

```ml
updatedAt
```

Unix time in milliseconds of the last metadata write.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L47)

<a id="field-field-storage-profiles-profile-username-username-src-storage-profiles-ml-529292567"></a>
### username

```ml
username
```

Login user name sent during authentication.


[View source](https://github.com/MiniLangProject/MiniSecureSSHClient/blob/main/src/storage/profiles.ml#L31)
