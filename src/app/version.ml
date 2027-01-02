// Copyright 2026 Nils Kopal
// Licensed under the Apache License, Version 2.0
//
// Product version of the application. The release tag, the installer and the
// update check all derive from this single constant; `tools/build-installer.ps1`
// aborts when it differs from the VERSION file at the repository root.
package app.version

// Semantic version without a leading "v": MAJOR.MINOR.PATCH.
const APP_VERSION = "1.9.1"

// Repository that hosts the desktop packages and the update metadata.
const REPOSITORY = "MiniLangProject/MiniSecureSSHClient"
