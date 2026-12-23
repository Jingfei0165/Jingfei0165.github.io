#!/bin/bash
set -e
python3 - <<'EOF'
from pathlib import Path
for f in ["index.html", "research/index.html", "talks/index.html"]:
    p = Path(f)
    s = p.read_text(encoding="utf-8")
    s = s.replace("updated 2026-11)", "updated 2026-12)")
    s = s.replace("2026-11-26", "2026-12-23")
    p.write_text(s, encoding="utf-8")
EOF
git config user.name "Jingfei Wang"
git config user.email "wjf2104296@mail.ustc.edu.cn"
git add -A
git commit -m "Update last-updated dates to December 2026"
git push
git rm -f u.1 .github/workflows/apply.yml
git commit -m "Remove temporary update helper"
git push
