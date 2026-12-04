#!/usr/bin/env bash
# Short release notes: pull requests merged since the last stable release,
# grouped by branch prefix (feat/ = Added, fix/ = Fixed, anything else = Changed).
# Needs gh with GH_TOKEN; run inside the repository or set GH_REPO.
set -euo pipefail

since=$(gh release list --exclude-pre-releases --limit 1 --json createdAt --jq '.[0].createdAt // ""')
search=""
[[ -n $since ]] && search="merged:>$since"

for base in develop main; do
  gh pr list --base "$base" --state merged --limit 200 --search "$search" \
    --json number,title,headRefName --jq '.[]
      | select(.headRefName != "develop" and .headRefName != "main")
      | [(if (.headRefName | test("^feat")) then 1 elif (.headRefName | test("^fix")) then 3 else 2 end),
         .number, .title] | @tsv'
done | sort -t$'\t' -k1,1n -k2,2n | awk -F'\t' '
  BEGIN { name[1] = "Added"; name[2] = "Changed"; name[3] = "Fixed" }
  $1 != last { if (NR > 1) print ""; print "### " name[$1]; last = $1 }
  { print "- " $3 " (#" $2 ")" }
  END { if (NR == 0) print "No changes since the last release." }'
