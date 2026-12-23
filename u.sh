#!/bin/bash
set -e
curl -sSL -H "Authorization: Bearer $GITHUB_TOKEN" -H "Accept: application/octet-stream" "https://api.github.com/repos/Jingfei0165/Jingfei0165.github.io/releases/assets/926335609" -o assets/CV_Jingfei_Wang.pdf
python3 - <<'EOF'
from pathlib import Path
p = Path("research/index.html")
s = p.read_text(encoding="utf-8")
anchor = '<h1 id="preprints">Preprints</h1>'
line = '\n<p><strong>[9]</strong> <a href="https://arxiv.org/abs/2612.36407">Data-driven policy gradient learning for continuous-time stochastic control under recursive utility.</a> (with Lijun Bo and Yijie Huang) Submitted, 2026. [<a href="https://arxiv.org/abs/2612.36407">ArXiv</a>]</p>'
assert anchor in s
if '[9]' not in s:
    s = s.replace(anchor, anchor + line, 1)
    p.write_text(s, encoding="utf-8")
EOF
git config user.name "Jingfei Wang"
git config user.email "wjf2104296@mail.ustc.edu.cn"
git add -A
git commit -m "Add recursive utility preprint arXiv:2612.36407 (submitted); update CV"
git push
git rm -f u.* _test_dsh.txt .github/workflows/apply.yml
git commit -m "Remove temporary update helper"
git push
