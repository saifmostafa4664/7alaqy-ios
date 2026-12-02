#!/bin/sh
# Xcode Cloud post-clone script for 7alaqy (Capacitor 6).
# Works as sh or zsh. Runs after Xcode Cloud clones the repo.
set -e
export HOMEBREW_NO_AUTO_UPDATE=1
export HOMEBREW_NO_INSTALL_CLEANUP=1

# Repo root: Xcode Cloud sets CI_PRIMARY_REPOSITORY_PATH. Fall back to two levels up from ios/App/ci_scripts.
ROOT="${CI_PRIMARY_REPOSITORY_PATH:-$(cd "$(dirname "$0")/../../.." && pwd)}"
cd "$ROOT"
echo "== repo root: $ROOT"
ls

echo "== install node and cocoapods"
brew install node cocoapods

echo "== npm install"
npm install

echo "== cap sync ios"
npx cap sync ios

echo "== pod install"
cd ios/App
pod install
echo "== done"
