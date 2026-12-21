#!/usr/bin/env bash
# Chép bản gốc trong .agents/ sang .claude/ để Claude (desktop app, Claude Code) đọc được.
# Gemini CLI, Codex và Cursor đọc thẳng .agents/ nên không cần bước này.
# Người bảo trì workspace chạy trong Git Bash, tại thư mục gốc workspace, mỗi khi sửa luật hoặc skill:
#   bash dong-bo-agent.sh          # đồng bộ
#   bash dong-bo-agent.sh --kiem   # chỉ kiểm, không sửa gì; báo nếu .claude đang lệch .agents
set -euo pipefail
cd "$(dirname "$0")"

[ -d .agents/rules ] && [ -d .agents/skills ] || { echo "Không thấy .agents/rules và .agents/skills. Dừng."; exit 1; }

if [ "${1:-}" = "--kiem" ]; then
  lech=0
  diff -rq .agents/rules .claude/rules >/dev/null 2>&1 || { echo "LỆCH: .claude/rules khác .agents/rules"; lech=1; }
  diff -rq .agents/skills .claude/skills >/dev/null 2>&1 || { echo "LỆCH: .claude/skills khác .agents/skills"; lech=1; }
  [ -e .claude/governance ] && { echo "LỆCH: còn thư mục cũ .claude/governance"; lech=1; }
  [ $lech -eq 0 ] && echo "Khớp: .claude đúng bằng .agents"
  exit $lech
fi

mkdir -p .claude
# Chỉ xoá những thư mục do script này sinh ra (và hai thư mục kiểu cũ), không đụng file khác trong .claude
rm -rf .claude/rules .claude/skills .claude/governance
cp -r .agents/rules .claude/rules
cp -r .agents/skills .claude/skills
cat > .claude/README.md <<'EOF'
# .claude/ — bản chép tự động, đừng sửa ở đây

`rules/` và `skills/` được chép từ `.agents/` bằng `bash dong-bo-agent.sh`.
Muốn sửa luật hay skill: sửa trong `.agents/`, rồi chạy lại script.
EOF
echo "Đã chép: $(find .claude/rules -type f | wc -l) file luật, $(find .claude/skills -name SKILL.md | wc -l) skill."
bash "$0" --kiem
