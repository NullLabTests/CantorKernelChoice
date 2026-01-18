#!/usr/bin/env bash
# cantor-safe-v3.sh - Run from anywhere, chooses/creates isolated folder

set -euo pipefail

GH_USER="NullLabTests"
REPO_NAME="CantorKernelChoice"
BRANCH="main"
DEFAULT_PROJECT_DIR="$HOME/CantorKernelChoice-Project"
TIMESTAMP_DIR="$HOME/cantor-project-$(date +%Y%m%d-%H%M%S)"
COMMIT_MSG="${1:-Update: Cantor + kernel RL sim improvements}"

echo "Safe Cantor setup - run from anywhere"
echo ""

# Ask if use existing or new folder
echo "Existing project folder found: ${DEFAULT_PROJECT_DIR}"
read -rp "Use existing folder? (Y/n - n = create new timestamped): " use_existing
if [[ "${use_existing,,}" != "n" ]]; then
  PROJECT_DIR="${DEFAULT_PROJECT_DIR}"
else
  PROJECT_DIR="${TIMESTAMP_DIR}"
fi

if [[ ! -d "${PROJECT_DIR}" ]]; then
  mkdir -p "${PROJECT_DIR}"
  echo "Created new folder: ${PROJECT_DIR}"
fi

cd "${PROJECT_DIR}" || { echo "Cannot cd"; exit 1; }
echo "Working in: $(pwd)"

# If no .git → init
if [[ ! -d .git ]]; then
  git init -b "${BRANCH}"
  git config --local user.name  "${GH_USER}"
  git config --local user.email "${GH_USER}@users.noreply.github.com"
fi

# Remote setup
git remote remove origin 2>/dev/null || true
git remote add origin "git@github.com:${GH_USER}/${REPO_NAME}.git"

# Basic files (only if missing/empty)
[[ -f LICENSE ]] || echo "MIT License - see https://opensource.org/licenses/MIT" > LICENSE
[[ -f README.md ]] || echo "# CantorKernelChoice\n\nPlaceholder - edit me" > README.md
[[ -f requirements.txt ]] || echo "torch\ngymnasium\nstable-baselines3\nnumpy\nmatplotlib" > requirements.txt
[[ -f main.py ]] || echo "print('CantorKernelChoice')" > main.py

# Commit
git add .
git commit -m "${COMMIT_MSG}" || echo "Nothing new to commit"

# Push logic - smart handling
if git ls-remote --exit-code --heads origin "${BRANCH}" >/dev/null 2>&1; then
  echo "Remote branch ${BRANCH} already exists."
  read -rp "Force push (overwrites remote)? (y/N): " force
  if [[ "${force,,}" == "y" ]]; then
    git push -u origin "${BRANCH}" --force
  else
    git pull origin "${BRANCH}" --allow-unrelated-histories || true
    git push -u origin "${BRANCH}"
  fi
else
  git push -u origin "${BRANCH}"
fi

echo ""
echo "Done!"
echo "Folder: $(pwd)"
echo "Repo:   https://github.com/${GH_USER}/${REPO_NAME}"
echo ""
echo "Now:"
echo "  cd $(pwd)"
echo "  # edit files"
echo "  git add . && git commit -m \"Your changes\""
echo "  git push"
