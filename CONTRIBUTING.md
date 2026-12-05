# Contributing / Contribuir

[English](#english) · [Español](#español)

## English

Thanks for helping make A-Chassis games safer. Contributions in English or Spanish are welcome.

### Good first contributions

- **Compatibility reports**: tell us which AC6 variant you tested and whether the patcher reached `seguro_listo`. Use the *Compatibility report* issue template.
- **Support for new variants**: chassis that use other remote, seat or emitter names.
- **Documentation**: translations, clearer installation steps, screenshots.
- **Tests**: reproducible place files or scripts that exercise the patcher.

Security bypasses must **not** be reported as issues or PRs. Follow [SECURITY.md](SECURITY.md).

### Project layout

| Path | What it is |
| ---- | ---------- |
| `src/init.luau` | The module. **All code changes go here.** |
| `ParcheadorAutomaticoAC6.server.luau` | Generated copy-paste version. Do not edit by hand. |
| `scripts/build-standalone.sh` | Regenerates the copy-paste version. |
| `wally.toml`, `default.project.json` | Wally / Rojo packaging. |

### Making a change

1. Fork the repo and create a branch.
2. Edit `src/init.luau`.
3. Regenerate the standalone script:
   ```bash
   ./scripts/build-standalone.sh
   ```
4. Test in Roblox Studio with at least one real AC6 vehicle. Check the `ac6_estado_parche` attribute and the output console.
5. If you change behaviour, add a line to `CHANGELOG.md` under *Unreleased*.
6. Open a pull request describing what you tested.

CI checks Luau syntax, that the standalone script is up to date, and that `wally.toml` and `Parcheador.VERSION` match.

### Code style

- Keep the existing style: tabs, lowercase Spanish identifiers.
- Never trust values sent by the client. The server picks sound IDs, destinations and limits.
- Wrap anything that touches user-built chassis in `pcall` / `ejecutarseguro` so one broken vehicle cannot stop the patcher.

## Español

Gracias por ayudar a que los juegos con A-Chassis sean más seguros. Se aceptan contribuciones en español o inglés.

- Todo cambio de código va en `src/init.luau`. Después ejecutá `./scripts/build-standalone.sh` para regenerar `ParcheadorAutomaticoAC6.server.luau`.
- Probá en Roblox Studio con al menos un vehículo AC6 real.
- Si cambiás el comportamiento, agregá una línea en `CHANGELOG.md`, en *Unreleased*.
- Las formas de saltarse el parche **no** se reportan como issue: seguí [SECURITY.md](SECURITY.md).
- Los reportes de compatibilidad (qué variante de AC6 probaste y si quedó en `seguro_listo`) son una gran primera contribución.
