#!/usr/bin/env bash
# Exercise the workflow in disposable local repositories. Never contact GitHub.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export GH_REPO=example/fork GITHUB_STEP_SUMMARY="$tmp/summary"
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
unset GIT_DIR GIT_WORK_TREE GIT_INDEX_FILE
cd "$tmp"
git init -q --bare -b main origin
git init -q -b main checkout
cd checkout
git config user.name Test
git config user.email test@example.invalid
git remote add origin "$tmp/origin"
mkdir scripts
cp "$root/scripts/sync-upstream.sh" scripts/
echo 'print("ok")' > scripts/validate-package.py
echo base > SKILL.md
git add .
git commit -qm base
git branch upstream/main
git push -q origin main

cat > "$tmp/gh" <<'STUB'
#!/usr/bin/env bash
set -eu
[[ "$1" == issue && "$3" == --repo && "$4" == example/fork ]]
case "$2" in
  list) cat ../issues ;;
  create) echo "$6" >> ../issues ;;
  *) exit 1 ;;
esac
STUB
chmod +x "$tmp/gh"
export PATH="$tmp:$PATH"
touch ../issues

sync_check() {
  bash scripts/sync-upstream.sh
  test -z "$(git status --porcelain)"
  test "$(wc -l < ../issues | tr -d ' ')" = "$1"
}

sync_check 0
git switch -q upstream/main
echo '*.tmp' > .gitignore
git add .gitignore
git commit -qm safe
git switch -q main
sync_check 0
git merge-base --is-ancestor upstream/main origin/main

git switch -q upstream/main
echo english > SKILL.md
git commit -qam english
git switch -q main
sync_check 1
grep -q SKILL.md ../summary
grep -qx base SKILL.md
sync_check 1
echo chinese > SKILL.md
git commit -qam chinese
sync_check 1
grep -q '合并冲突' ../summary
grep -qx chinese SKILL.md

git switch -qc safe-change origin/main
echo '*.old' >> .gitignore
git commit -qam safe-again
git branch -f upstream/main HEAD
git switch -q main
echo 'raise SystemExit("invalid package")' > scripts/validate-package.py
git commit -qam invalid
sync_check 2
grep -q 'invalid package' ../summary
if git merge-base --is-ancestor upstream/main origin/main; then exit 1; fi
echo "Sync tests passed"
