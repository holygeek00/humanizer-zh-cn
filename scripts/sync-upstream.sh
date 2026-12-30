#!/usr/bin/env bash
# Run in a clean, disposable checkout after fetching upstream/main.
set -euo pipefail
: "${GH_REPO:?Set GH_REPO to the fork owner/repo}"
sha=$(git rev-parse upstream/main)
base=$(git merge-base HEAD "$sha")
if [[ "$base" == "$sha" ]]; then
  echo "Already up to date with upstream $sha"
  exit 0
fi

review() {
  local reason=$1 title body existing
  title="[upstream-sync] Review upstream ${sha:0:12}"
  body=$(cat <<BODY
上游更新需要人工检查，未推送到 main。

- 原因：$reason
- [上游提交](https://github.com/blader/humanizer/commit/$sha)
- [从上次同步至今的变化](https://github.com/blader/humanizer/compare/$base...$sha)

\`\`\`text
$2
\`\`\`

请根据 LOCALIZATION.md 对照中文规则，保留中文示例与署名。
BODY
)
  if git rev-parse --verify -q MERGE_HEAD >/dev/null; then
    git merge --abort
  fi
  printf '%s\n' "$body" >> "${GITHUB_STEP_SUMMARY:-/dev/stdout}"
  # gh otherwise may select the parent repository when run in a fork.
  existing=$(gh issue list --repo "$GH_REPO" --state open --search "$title in:title" --json title --jq '.[].title')
  if ! grep -Fxq "$title" <<< "$existing"; then
    gh issue create --repo "$GH_REPO" --title "$title" --body "$body"
  fi
  exit 0
}

if ! git merge --no-commit --no-ff "$sha"; then
  conflicts=$(git diff --name-only --diff-filter=U)
  [[ -n "$conflicts" ]] || exit 1
  review "合并冲突" "$conflicts"
fi

# Never run an upstream validator or silently replace localized files.
changes=$(git diff --cached --name-only --no-renames HEAD -- . \
  ':(exclude,top).gitignore' ':(exclude,top).editorconfig' ':(exclude,top)docs/*.md')
if [[ -n "$changes" ]]; then
  review "涉及中文包、仓库配置或其他需审查的文件" "$changes"
fi
if ! result=$(python3 -I scripts/validate-package.py 2>&1); then
  review "包校验失败" "$result"
fi
git commit -m "Sync upstream ${sha:0:12}"
git push origin HEAD:main
