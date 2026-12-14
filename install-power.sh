#!/usr/bin/env bash
# Instala el Kiro Power 'claro-ui-design-2025' en macOS / Linux.
# Uso:
#   ./install-power.sh [--kiro-home ~/.kiro]
set -euo pipefail

KIRO_HOME="${HOME}/.kiro"
while [[ $# -gt 0 ]]; do
  case "$1" in
    --kiro-home) KIRO_HOME="$2"; shift 2 ;;
    -h|--help) echo "Uso: $0 [--kiro-home ~/.kiro]"; exit 0 ;;
    *) echo "Opcion desconocida: $1" >&2; exit 2 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
POWER_ROOT="${SCRIPT_DIR}"
POWER_NAME="claro-ui-design-2025"
DISPLAY_NAME="Claro UI · Design 2025 (Claro Atlas)"
DESCRIPTION="Sistema de diseno UX/UI Claro Atlas 2025"

TARGET_POWER_DIR="${KIRO_HOME}/powers/installed/${POWER_NAME}"
mkdir -p "${TARGET_POWER_DIR}" "${KIRO_HOME}/powers/registries"

for item in POWER.md README.md .gitignore steering assets; do
  if [[ -e "${POWER_ROOT}/${item}" ]]; then
    rm -rf "${TARGET_POWER_DIR}/${item}"
    cp -R "${POWER_ROOT}/${item}" "${TARGET_POWER_DIR}/${item}"
  fi
done

python3 - "${KIRO_HOME}" "${POWER_NAME}" "${DISPLAY_NAME}" "${DESCRIPTION}" "${POWER_ROOT}" <<'PY'
import json, os, sys
kiro_home, name, display, desc, power_root = sys.argv[1:6]
installed_path = os.path.join(kiro_home, "powers", "installed.json")
user_added_path = os.path.join(kiro_home, "powers", "registries", "user-added.json")

try:
    installed = json.load(open(installed_path, encoding="utf-8"))
except Exception:
    installed = {"version": "1.0.0", "installedPowers": [], "dismissedAutoInstalls": []}
installed.setdefault("installedPowers", [])
installed.setdefault("dismissedAutoInstalls", [])
if not any(p.get("name") == name for p in installed["installedPowers"]):
    installed["installedPowers"].append({"name": name, "registryId": "user-added"})
with open(installed_path, "w", encoding="utf-8") as f:
    json.dump(installed, f, indent=2, ensure_ascii=False); f.write("\n")

try:
    user_added = json.load(open(user_added_path, encoding="utf-8"))
except Exception:
    user_added = {"powers": []}
user_added.setdefault("powers", [])
entry = {
    "name": name, "displayName": display, "description": desc,
    "source": {"type": "local", "path": os.path.realpath(power_root)},
}
for i, p in enumerate(user_added["powers"]):
    if p.get("name") == name:
        user_added["powers"][i] = entry; break
else:
    user_added["powers"].append(entry)
with open(user_added_path, "w", encoding="utf-8") as f:
    json.dump(user_added, f, indent=2, ensure_ascii=False); f.write("\n")
PY

echo "Instalado '${POWER_NAME}' en: ${TARGET_POWER_DIR}"
