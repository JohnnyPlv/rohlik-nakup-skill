#!/usr/bin/env bash
# Instalace skillu "nakupovani" do Claude Code.
#
# - SKILL.md (workflow) se při opakovaném spuštění aktualizuje.
# - Datové soubory (recepty.md, zasoby.md, historie.md) se kopírují JEN pokud
#   ještě neexistují — vaše recepty a historie se nikdy nepřepíšou.

set -euo pipefail

SKILL_NAME="nakupovani"
SRC="$(cd "$(dirname "$0")/skill" && pwd)"
DEST="${HOME}/.claude/skills/${SKILL_NAME}"

echo "Instaluji skill '${SKILL_NAME}' do ${DEST}"
mkdir -p "${DEST}"

# Workflow — vždy aktualizovat
cp "${SRC}/SKILL.md" "${DEST}/SKILL.md"
echo "  ✓ SKILL.md (workflow aktualizován)"

# Datové soubory — nikdy nepřepisovat existující
for f in recepty.md zasoby.md historie.md; do
  if [ -f "${DEST}/${f}" ]; then
    echo "  • ${f} už existuje — ponechávám (vaše data se nepřepisují)"
  else
    cp "${SRC}/${f}" "${DEST}/${f}"
    echo "  ✓ ${f} (šablona vytvořena)"
  fi
done

echo
echo "Hotovo! Další kroky:"
echo "  1. Uprav ~/.claude/skills/${SKILL_NAME}/zasoby.md (konfigurace domácnosti)"
echo "  2. Doplň své recepty do ~/.claude/skills/${SKILL_NAME}/recepty.md"
echo "  3. Spusť:  claude --chrome   a napiš  /${SKILL_NAME}"
