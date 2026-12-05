#!/usr/bin/env bash
# Genera ParcheadorAutomaticoAC6.server.luau (version de copiar y pegar)
# a partir del modulo src/init.luau.
#
#   ./scripts/build-standalone.sh          -> regenera el archivo
#   ./scripts/build-standalone.sh --check  -> falla si el archivo esta desactualizado
set -euo pipefail

raiz="$(cd "$(dirname "$0")/.." && pwd)"
origen="$raiz/src/init.luau"
destino="$raiz/ParcheadorAutomaticoAC6.server.luau"

if [ "$(tail -n 1 "$origen" | tr -d '\r')" != "return Parcheador" ]; then
	echo "src/init.luau debe terminar con 'return Parcheador'" >&2
	exit 1
fi

generar() {
	echo "-- ARCHIVO GENERADO desde src/init.luau por scripts/build-standalone.sh."
	echo "-- No lo edites a mano: cambiá src/init.luau y volvé a ejecutar el script."
	echo "-- Instalacion: pegá este contenido en un Script dentro de ServerScriptService."
	echo
	sed '$d' "$origen" | tr -d '\r'
	echo "Parcheador.iniciar()"
	echo "script.Destroying:Connect(Parcheador.detener)"
}

if [ "${1:-}" = "--check" ]; then
	if ! diff -q <(generar) <(tr -d '\r' < "$destino") > /dev/null; then
		echo "ParcheadorAutomaticoAC6.server.luau esta desactualizado." >&2
		echo "Ejecutá ./scripts/build-standalone.sh y hacé commit del resultado." >&2
		exit 1
	fi
	echo "ParcheadorAutomaticoAC6.server.luau esta al dia."
else
	generar > "$destino"
	echo "Generado $destino"
fi
