#!/usr/bin/env bash
set -euo pipefail

# Pas deze voorbeeldlijst aan naar je eigen standaardpackages.
PACKAGES=(
    requests
    rich
    python-dotenv
)

# 1. Controleer of Python 3 beschikbaar is.
if command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1; then
    PYTHON="$(command -v python3)"
elif command -v python >/dev/null 2>&1 && python -c 'import sys; sys.exit(sys.version_info.major != 3)' 2>/dev/null; then
    PYTHON="$(command -v python)"
else
    echo "Fout: Python 3 is niet beschikbaar. Installeer eerst Python 3." >&2
    exit 1
fi

echo "Python: $("$PYTHON" --version)"

# 2. Controleer of uv beschikbaar is.
if ! command -v uv >/dev/null 2>&1 || ! uv --version >/dev/null 2>&1; then
    echo "Fout: uv is niet beschikbaar." >&2
    echo "Installatie-instructies: https://docs.astral.sh/uv/getting-started/installation/" >&2
    exit 1
fi

echo "uv: $(uv --version)"

# 3. Maak een virtuele omgeving in de huidige werkmap.
VENV=".venv"

if [[ ! -e "$VENV" ]]; then
    uv venv --python "$PYTHON" "$VENV"
elif [[ ! -f "$VENV/pyvenv.cfg" || ! -x "$VENV/bin/python" ]]; then
    echo "Fout: $VENV bestaat, maar is geen bruikbare virtuele omgeving." >&2
    exit 1
else
    echo "Bestaande virtuele omgeving wordt gebruikt."
fi

# 4. Installeer de standaardpackages in de virtuele omgeving.
uv pip install --python "$VENV/bin/python" "${PACKAGES[@]}"

echo "Installatie voltooid."
echo "Activeer de omgeving met: source $VENV/bin/activate"
