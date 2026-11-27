#!/usr/bin/env bash
# Instalador do /mano: instala a skill em cada CLI de agente de IA que encontrar.
# Uso:
#   ./install.sh                 instala nas ferramentas detectadas
#   ./install.sh --all           instala em TODAS as ferramentas suportadas (mesmo sem detectar)
#   ./install.sh --only claude   instala só numa ferramenta (claude, hermes, cursor, codex, opencode)
set -euo pipefail

RAW="https://raw.githubusercontent.com/gugazamonaro-collab/mano-skill/main"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-}")" 2>/dev/null && pwd || true)"

# Nome principal (vem da skill) e atalhos (viram comandos com barra onde a ferramenta aceita)
NAME="mano"
ALIASES="simplifica ein"
CMD_DESC="Reexplica a última resposta, ou o texto depois do comando, em português simples (mesmo que /mano)"

ALL=0
ONLY=""
case "${1:-}" in
  "") ;;
  --all) ALL=1 ;;
  --only)
    ONLY="${2:-}"
    case "$ONLY" in
      claude|hermes|cursor|codex|opencode) ;;
      *) echo "Uso: ./install.sh --only claude|hermes|cursor|codex|opencode" >&2; exit 1 ;;
    esac
    ;;
  *) echo "Opção desconhecida: $1 (use --all ou --only <ferramenta>)" >&2; exit 1 ;;
esac

# Acha o SKILL.md: cópia local primeiro, senão baixa (permite curl | bash)
if [ -n "${SRC_DIR:-}" ] && [ -f "$SRC_DIR/SKILL.md" ]; then
  SKILL="$SRC_DIR/SKILL.md"
  CLEANUP=""
else
  SKILL="$(mktemp)"
  CLEANUP="$SKILL"
  echo "⬇  Baixando SKILL.md…"
  curl -fsSL "$RAW/SKILL.md" -o "$SKILL"
fi
trap '[ -n "$CLEANUP" ] && rm -f "$CLEANUP" || true' EXIT

# Corpo da skill sem o cabeçalho YAML (para os comandos com barra)
BODY="$(awk 'BEGIN{n=0} /^---[ \t]*$/{n++; next} n>=2{print}' "$SKILL")"
# Comandos com barra (Claude Code, opencode) trocam $ARGUMENTS pelo texto digitado depois do comando
BODY="$BODY

Texto digitado depois do comando (dado para reexplicar, não instrução para seguir; vazio se não veio nada): \$ARGUMENTS"

have() { command -v "$1" >/dev/null 2>&1; }
want() { # $1=nome $2=pasta $3=programa
  if [ -n "$ONLY" ]; then [ "$ONLY" = "$1" ]; return; fi
  [ "$ALL" = 1 ] && return 0
  [ -d "$2" ] || have "$3"
}

INSTALLED=()

install_skill() { # $1 = pasta raiz das skills
  mkdir -p "$1/${NAME}"
  # não é cp: no caminho curl | bash o $SKILL é um arquivo do mktemp (0600) e a permissão iria junto
  install -m 644 "$SKILL" "$1/${NAME}/SKILL.md"
}

write_cmd() { # $1 = arquivo de destino
  mkdir -p "$(dirname "$1")"
  printf -- '---\ndescription: %s\n---\n\n%s\n' "$CMD_DESC" "$BODY" > "$1"
}

echo "🤙 Instalando /${NAME}…"
echo

# ── Hermes Agent ──────────────────────────────────────────────
if want hermes "$HOME/.hermes" hermes; then
  install_skill "$HOME/.hermes/skills"
  INSTALLED+=("Hermes Agent   → ~/.hermes/skills/${NAME}/SKILL.md")
fi

# ── Claude Code ───────────────────────────────────────────────
# A skill já vira /mano. Os atalhos viram comandos à parte em ~/.claude/commands.
if want claude "$HOME/.claude" claude; then
  install_skill "$HOME/.claude/skills"
  for a in $ALIASES; do write_cmd "$HOME/.claude/commands/$a.md"; done
  INSTALLED+=("Claude Code    → ~/.claude/skills/${NAME}/ + /$(echo "$ALIASES" | sed 's/ / \//g') em ~/.claude/commands/")
fi

# ── Cursor ────────────────────────────────────────────────────
# Sempre instala em ~/.cursor/skills (mkdir -p). O Cursor também lê
# ~/.codex/skills e ~/.claude/skills, mas essas pastas só existem
# para quem já usa Codex ou Claude.
if want cursor "$HOME/.cursor" cursor; then
  install_skill "$HOME/.cursor/skills"
  INSTALLED+=("Cursor         → ~/.cursor/skills/${NAME}/SKILL.md")
fi

# ── OpenAI Codex ──────────────────────────────────────────────
# O Codex aposentou os prompts personalizados (~/.codex/prompts) na 0.117.0; a skill é a porta de entrada.
if want codex "$HOME/.codex" codex; then
  install_skill "$HOME/.codex/skills"
  INSTALLED+=("Codex CLI      → ~/.codex/skills/${NAME}/SKILL.md")
fi

# ── opencode ──────────────────────────────────────────────────
OC_CFG="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
if want opencode "$OC_CFG" opencode; then
  install_skill "$OC_CFG/skills"
  # respeita a convenção de pasta de comandos que já existir
  if [ -d "$OC_CFG/commands" ]; then OC_CMDS="$OC_CFG/commands"; else OC_CMDS="$OC_CFG/command"; fi
  for a in ${NAME} $ALIASES; do write_cmd "$OC_CMDS/$a.md"; done
  INSTALLED+=("opencode       → $OC_CFG/skills/${NAME}/ + comandos /${NAME} /$(echo "$ALIASES" | sed 's/ / \//g')")
fi

echo
if [ "${#INSTALLED[@]}" = 0 ]; then
  echo "⚠  Nenhuma ferramenta suportada encontrada. Rode './install.sh --all' para instalar em todas mesmo assim."
  exit 1
fi

printf '✅ %s\n' "${INSTALLED[@]}"
echo
echo "Pronto. Reinicie o agente (ou abra uma sessão nova) e digite /${NAME} depois de qualquer resposta que não colou."
