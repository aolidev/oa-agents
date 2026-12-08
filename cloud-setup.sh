#!/usr/bin/env bash
# Antigravity / Gemini cloud environment setup ONLY.
# Do NOT use automatically for Claude Code or other agents — Claude Code uses
# install.sh and native marketplace plugins (hooks, subagents, MCP) instead.
# Installs rtk and links skills from oa-agents, caveman, and ponytail into ~/.agents/skills, plus oa-status and oa-verify-svg shims.
set -euo pipefail

# Non-interactive bash shells (including BASH_ENV) load ~/.local/bin and OA_AGENTS_HOME:
# lines go first, above the interactive guard, so no part of ~/.bashrc is deleted.
for LINE in \
  'export PATH="$HOME/.local/bin:$PATH"' \
  'export OA_AGENTS_HOME="$HOME/.agents/oa-agents"'
do
  if ! grep -qxF "$LINE" "$HOME/.bashrc" 2>/dev/null; then
    { echo "$LINE"; cat "$HOME/.bashrc" 2>/dev/null || true; } > "$HOME/.bashrc.new" && mv "$HOME/.bashrc.new" "$HOME/.bashrc"
  fi
done
export PATH="$HOME/.local/bin:$PATH"
export OA_AGENTS_HOME="$HOME/.agents/oa-agents"

# 1. Install rtk if missing and register its Antigravity plugin
if ! command -v rtk >/dev/null 2>&1; then
  curl -fsSL https://raw.githubusercontent.com/rtk-ai/rtk/master/install.sh | sh
fi
rtk init --agent antigravity --global --auto-patch >/dev/null 2>&1 || true

# 2. Clone plugin skill repos
PLUGINS_DIR="$HOME/.local/share/plugins"
SKILLS_DIR="$HOME/.agents/skills"
mkdir -p "$PLUGINS_DIR" "$SKILLS_DIR"

if [ ! -d "$PLUGINS_DIR/caveman/.git" ]; then
  git clone --depth 1 https://github.com/JuliusBrussee/caveman.git "$PLUGINS_DIR/caveman"
fi
if [ ! -d "$PLUGINS_DIR/ponytail/.git" ]; then
  git clone --depth 1 https://github.com/DietrichGebert/ponytail.git "$PLUGINS_DIR/ponytail"
fi

# Locate oa-agents (pinned ref, current checkout, mounted workspace, or default clone)
OA_AGENTS_REPO="${OA_AGENTS_REPO:-https://github.com/aolidev/oa-agents.git}"
OA_AGENTS_REF="${OA_AGENTS_REF:-}"

SCRIPT_DIR=""
if [ -n "${BASH_SOURCE[0]:-}" ] && [ -f "${BASH_SOURCE[0]}" ]; then
  SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
fi

if [ -n "$OA_AGENTS_REF" ]; then
  if [ -n "$SCRIPT_DIR" ] && [ "$SCRIPT_DIR" = "$PLUGINS_DIR/oa-agents" ] && [ -d "$SCRIPT_DIR/skills" ]; then
    OA_AGENTS_DIR="$SCRIPT_DIR"
  else
    if [ ! -d "$PLUGINS_DIR/oa-agents/.git" ]; then
      git -c advice.detachedHead=false clone --depth 1 --branch "$OA_AGENTS_REF" "$OA_AGENTS_REPO" "$PLUGINS_DIR/oa-agents"
    else
      git -C "$PLUGINS_DIR/oa-agents" fetch --depth 1 origin "$OA_AGENTS_REF"
      git -C "$PLUGINS_DIR/oa-agents" -c advice.detachedHead=false checkout --detach FETCH_HEAD
    fi
    OA_AGENTS_DIR="$PLUGINS_DIR/oa-agents"
  fi
elif [ -n "$SCRIPT_DIR" ] && [ -d "$SCRIPT_DIR/skills" ]; then
  OA_AGENTS_DIR="$SCRIPT_DIR"
elif [ -d "$HOME/aolidev/oa-agents/skills" ]; then
  OA_AGENTS_DIR="$HOME/aolidev/oa-agents"
elif [ -d "$HOME/oliverassad/oa-agents/skills" ]; then
  OA_AGENTS_DIR="$HOME/oliverassad/oa-agents"
else
  if [ ! -d "$PLUGINS_DIR/oa-agents/.git" ]; then
    git clone --depth 1 "$OA_AGENTS_REPO" "$PLUGINS_DIR/oa-agents"
  fi
  OA_AGENTS_DIR="$PLUGINS_DIR/oa-agents"
fi

# 3. Link oa-agents root and skills into ~/.agents
ln -sfn "$OA_AGENTS_DIR" "$HOME/.agents/oa-agents"

for d in "$OA_AGENTS_DIR"/skills/*/; do
  [ -d "$d" ] || continue
  ln -sfn "${d%/}" "$SKILLS_DIR/$(basename "$d")"
done

for repo in caveman ponytail; do
  for f in "$PLUGINS_DIR/$repo"/skills/*/SKILL.md; do
    [ -f "$f" ] || continue
    d=$(dirname "$f")
    ln -sfn "$d" "$SKILLS_DIR/$(basename "$d")"
  done
done

# 4. Install CLI shims into ~/.local/bin
BIN_DIR="$HOME/.local/bin"
mkdir -p "$BIN_DIR"

cat > "$BIN_DIR/oa-status" <<'EOF'
#!/usr/bin/env bash
exec python3 "${OA_AGENTS_HOME:-$HOME/.agents/oa-agents}/hooks/status.py" --text "$@"
EOF

cat > "$BIN_DIR/oa-verify-svg" <<'EOF'
#!/usr/bin/env bash
exec python3 "${OA_AGENTS_HOME:-$HOME/.agents/oa-agents}/skills/svg-figures/verify_svg.py" "$@"
EOF

chmod +x "$BIN_DIR/oa-status" "$BIN_DIR/oa-verify-svg"
