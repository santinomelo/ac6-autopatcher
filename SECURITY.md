# Security Policy / Política de seguridad

[English](#english) · [Español](#español)

## English

### Supported versions

| Version | Supported |
| ------- | --------- |
| 1.1.x   | ✅        |
| 1.0.x   | ⚠️ Critical fixes only |
| < 1.0   | ❌        |

### Reporting a vulnerability

**Please do not open a public issue for security problems**, especially bypasses of the patch. A public report gives exploiters a working method before games can update.

Report privately through GitHub instead:
**[Report a vulnerability](https://github.com/santinomelo/ac6-autopatcher/security/advisories/new)** (Security tab → *Report a vulnerability*).

Please include:

- The AC6 / A-Chassis version or variant affected (a place file or model link helps).
- The client-side code or remote calls used to reproduce it.
- What happens and what you expected to happen.
- The patcher release (for example `v1.1.0`, or `Parcheador.VERSION` if you installed it with Wally).

### What to expect

- Acknowledgement within **7 days**.
- An initial assessment within **14 days**.
- A fix released as soon as possible, with credit to you in the release notes unless you prefer to stay anonymous.

### Scope

In scope: anything that lets a client create, play, modify or position sounds the server did not authorize through a patched `AC6_FE_Sounds` remote, or that crashes or disables the patcher.

Out of scope: vulnerabilities in other A-Chassis remotes that this project does not patch (reports are still welcome as feature requests), Roblox engine bugs and audio permission issues.

## Español

### Cómo reportar una vulnerabilidad

**No abras un issue público para problemas de seguridad**, sobre todo si encontraste una forma de saltarte el parche. Un reporte público les da a los exploiters un método funcional antes de que los juegos puedan actualizar.

Reportalo en privado desde GitHub:
**[Reportar una vulnerabilidad](https://github.com/santinomelo/ac6-autopatcher/security/advisories/new)** (pestaña Security → *Report a vulnerability*).

Incluí la versión o variante de AC6, el código del cliente para reproducirlo, lo que pasa frente a lo que esperabas y la versión del parcheador (por ejemplo `v1.1.0`).

Respondo en un máximo de **7 días** y doy una evaluación inicial en **14 días**. Si querés, te doy crédito en las notas de la versión que lo corrija.
