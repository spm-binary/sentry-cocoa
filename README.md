# sentry-cocoa

Minimal SwiftPM binary mirror for the `Sentry` product used by PadelTick.

Upstream package:
`https://github.com/getsentry/sentry-cocoa`

Mirrored package URL:
`https://github.com/spm-binary/sentry-cocoa.git`

Resolved upstream version:
`8.58.0`

## Consumer Override

Keep the real upstream dependency in the consuming `Package.swift`, then redirect
SwiftPM resolution from the consumer package root:

```sh
swift package config set-mirror \
  --original https://github.com/getsentry/sentry-cocoa \
  --mirror https://github.com/spm-binary/sentry-cocoa.git
```

This writes `.swiftpm/configuration/mirrors.json` for a repo-local override.

## Scope

This mirror currently exposes only the `Sentry` product because that is the
product imported by PadelTick. Add and verify more upstream products before using
this mirror as a full replacement for other apps.
