#!/usr/bin/env bash
# -----------------------------------------------------------------------------
# init_hexagonal_structure.sh
# -----------------------------------------------------------------------------
# Bootstrap a clean **Hexagonal / DDD** repo layout for the Tesla Delivery
# Companion project (or any Node + React‑Native stack). Run this once from the
# project root.  Designed to be executed from IntelliJ IDEA’s built‑in Terminal
# or Gitpod.                                                              v1.0.0
# -----------------------------------------------------------------------------
# Usage:
#   chmod +x init_hexagonal_structure.sh
#   ./init_hexagonal_structure.sh
# -----------------------------------------------------------------------------
set -euo pipefail

# Colors for output
GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

say_ok()   { echo -e "${GREEN}✔${NC} $1"; }
say_info() { echo -e "${CYAN}➜${NC} $1"; }

ROOT_DIR=$(pwd)

read -rp "This will create a new repo skeleton under: $ROOT_DIR. Continue? [y/N] " ans
[[ $ans =~ ^[Yy]$ ]] || { echo "Aborted."; exit 1; }

# ----------------------------------------------------------------------------
# Common function to create folder + .gitkeep so Git tracks empties
# ----------------------------------------------------------------------------
create_dir() {
  local dir="$1"
  mkdir -p "$dir"
  touch "$dir/.gitkeep"
  say_ok "created $dir/"
}

# ----------------------------------------------------------------------------
# Top‑level folders (matches README)
# ----------------------------------------------------------------------------
for dir in app backend infra prisma docs; do
  create_dir "$dir"
done

# ----------------------------------------------------------------------------
# React‑Native (Mobile) skeleton
# ----------------------------------------------------------------------------
create_dir app/components
create_dir app/hooks
create_dir app/assets/images
create_dir app/__tests__

# ----------------------------------------------------------------------------
# Backend Hexagonal structure
# ----------------------------------------------------------------------------
create_dir backend/src/core/domain
create_dir backend/src/core/application
create_dir backend/src/core/ports
create_dir backend/src/adapters/inbound/rest
create_dir backend/src/adapters/inbound/webhook
create_dir backend/src/adapters/outbound/drive
create_dir backend/src/adapters/outbound/tesla
create_dir backend/src/adapters/outbound/mail
create_dir backend/src/adapters/outbound/db
create_dir backend/src/config
create_dir backend/src/routes
create_dir backend/src/services
create_dir backend/src/scripts
create_dir backend/tests/unit
create_dir backend/tests/integration

# ----------------------------------------------------------------------------
# Infrastructure & CI helpers
# ----------------------------------------------------------------------------
create_dir infra/k8s
create_dir infra/terraform
create_dir .github/workflows

# ----------------------------------------------------------------------------
# Init basic files if missing
# ----------------------------------------------------------------------------
if [[ ! -f .gitignore ]]; then
  say_info "Adding starter .gitignore"
  cat > .gitignore <<'EOF'
node_modules/
dist/
.env*
EOF
fi

if [[ ! -f README.md ]]; then
  say_info "Adding placeholder README.md"
  echo "# New Hexagonal Project" > README.md
fi

# ----------------------------------------------------------------------------
# Done
# ----------------------------------------------------------------------------
say_ok "Repo skeleton complete!"
