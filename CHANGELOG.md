# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [Unreleased]

## [1.1.0]

### Added
- Wally package `santinomelo/ac6-autopatcher` (server realm) and `default.project.json` for Rojo.
- Module API: `Parcheador.iniciar(opciones)`, `Parcheador.detener()`, `Parcheador.cantidadparcheados()` and `Parcheador.VERSION`.
- `iniciar` accepts configuration overrides and warns about unknown keys or wrong types.
- CI: Luau syntax check, standalone-script sync check and version check.
- `SECURITY.md`, `CONTRIBUTING.md`, issue and pull request templates.

### Changed
- The source now lives in `src/init.luau`. `ParcheadorAutomaticoAC6.server.luau` is generated from it and still works as a copy-paste `Script`.
- The retry loop stops when `Parcheador.detener()` is called instead of depending on `script.Parent`. The copy-paste version calls `detener()` when its `Script` is destroyed, as before.
- After `detener()`, remotes waiting for dependencies are rechecked only when they receive a request. They stay protected.

### Unchanged
- Request validation, limits and the `ac6_*_parche` attributes are the same as in 1.0.0.

## [1.0.0] - 2026-08-22

### Added
- First release: server-side replacement for vulnerable `AC6_FE_Sounds` remotes.

[Unreleased]: https://github.com/santinomelo/ac6-autopatcher/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/santinomelo/ac6-autopatcher/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/santinomelo/ac6-autopatcher/releases/tag/v1.0.0
