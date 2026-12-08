#!/usr/bin/env bash
# Reusable Antigravity cloud project setup script.
# Copy to /home/antigravity/env-setup.sh or run from .agents/environment.json.
set -euo pipefail

export OA_AGENTS_REPO="${OA_AGENTS_REPO:-https://github.com/aolidev/oa-agents.git}"
export OA_AGENTS_REF="${OA_AGENTS_REF:-antigravity-v2}"

DIR="$HOME/.local/share/plugins/oa-agents"
mkdir -p "$HOME/.local/share/plugins"
if [ ! -d "$DIR/.git" ]; then
  git -c advice.detachedHead=false clone --depth 1 --branch "$OA_AGENTS_REF" "$OA_AGENTS_REPO" "$DIR"
else
  git -C "$DIR" fetch --depth 1 origin "$OA_AGENTS_REF"
  git -C "$DIR" -c advice.detachedHead=false checkout --detach FETCH_HEAD
fi

exec bash "$DIR/cloud-setup.sh"
