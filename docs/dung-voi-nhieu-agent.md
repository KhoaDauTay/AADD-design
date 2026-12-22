# Dùng workspace với nhiều AI agent

Workspace này không gắn với một hãng AI nào. Cùng một thư mục, designer có thể mở bằng Claude, Gemini, Codex hay Cursor; mọi agent đều
đọc cùng một bộ luật và cùng một bộ skill. Tài liệu này giải thích cách đó hoạt động, nên chọn công cụ nào, và cách nối Figma cho
từng công cụ. Ngày kiểm: 2026-12-22.

## 1. Ý tưởng chính: một bản gốc, nhiều "cửa vào"

Mỗi hãng AI có thói quen đọc file riêng: Claude tìm `CLAUDE.md` và thư mục `.claude/`, Gemini tìm `GEMINI.md`, Codex và Cursor tìm
`AGENTS.md`. Nếu chép luật vào từng chỗ, sớm muộn các bản sẽ lệch nhau và agent này làm khác agent kia. Vì vậy workspace giữ **một
bản gốc** trong thư mục `.agents/`, và mỗi "cửa vào" chỉ trỏ về đó:

```
.agents/rules/     ← BẢN GỐC của luật (6 file)
.agents/skills/    ← BẢN GỐC của 22 skill
AGENTS.md          ← cửa vào cho Codex, Cursor và các agent theo chuẩn AGENTS.md: bảo agent đọc 6 file luật
GEMINI.md          ← cửa vào cho Gemini: nạp AGENTS.md và 6 file luật bằng dấu @
CLAUDE.md          ← cửa vào cho Claude: nạp AGENTS.md và bộ nhớ
.claude/rules, .claude/skills  ← BẢN CHÉP cho Claude, sinh bằng script, không sửa tay
```

Vì sao Claude cần bản chép? Thư mục `.agents/skills/` là nơi chuẩn chung mà Gemini CLI, Codex và Cursor đều đọc, nhưng đến thời điểm
kiểm, Claude Code vẫn chỉ đọc `.claude/skills/` (đây là một yêu cầu tính năng đang mở trên GitHub của Claude Code). Claude desktop app
khi thêm thư mục cũng nạp `.claude/rules/` và `.claude/skills/`. Script `dong-bo-agent.sh` chép bản gốc sang đó.

## 2. Agent nào đọc gì

| Agent | Đọc luật từ | Đọc skill từ | Ghi chú |
|---|---|---|---|
| **Claude desktop app** (thêm thư mục vào chat) | `CLAUDE.md`, `.claude/rules/` | `.claude/skills/` | Dễ nhất cho designer: có giao diện, không cần terminal |
| **Claude Code** | `CLAUDE.md`, `.claude/rules/` | `.claude/skills/` | Chạy trong terminal hoặc VS Code |
| **Gemini CLI** | `GEMINI.md` (nạp file qua dấu @) | `.agents/skills/` | Chạy trong terminal. Bản cũ có thể phải bật tính năng skill trong cài đặt; gõ `/skills list` để kiểm |
| **Codex** (app, CLI, IDE) | `AGENTS.md` | `.agents/skills/` | `AGENTS.md` không tự nạp file khác, nên nó ra lệnh cho agent đọc 6 file luật ngay đầu phiên |
| **Cursor** | `AGENTS.md` | `.agents/skills/` | Cursor cũng đọc `.claude/skills/`, nên mỗi skill có thể hiện hai lần — cùng nội dung, chọn cái nào cũng được |
| **Google Antigravity** | chưa kiểm | chưa kiểm | Có thể dùng thư mục `.agent/` (không có chữ s); thử trước khi giao cho designer |
| **App chat không mở được thư mục** (Gemini app, ChatGPT…) | — | — | Không đọc/ghi được workspace, nên không theo được quy trình; xem mục 5 |

## 3. Nên chọn công cụ nào cho designer

Designer không rành IT nên ưu tiên công cụ có giao diện, mở được thư mục và có connector Figma:

1. **Claude desktop app** — thêm thư mục bằng nút **+ → Add folder**, bật connector Figma. Không cần terminal.
2. **Cursor** hoặc **Codex app** — có giao diện, mở thư mục như mở một project. Phù hợp với designer đã quen VS Code.
3. **Gemini CLI**, **Claude Code**, **Codex CLI** — chạy trong terminal; chỉ nên dùng khi có người kỹ thuật cài sẵn giúp.

Dùng công cụ nào thì workspace vẫn như nhau: cùng 9 bước, cùng file `task.md`/`progress.md`, cùng trang `AI · <VIỆC>` trong Figma.
Một việc có thể bắt đầu bằng Claude và làm tiếp bằng Gemini, vì trạng thái nằm trong file chứ không nằm trong lịch sử chat.

## 4. Nối Figma và các ứng dụng khác cho từng agent

Workspace chỉ nói *dùng Figma để làm gì*; mỗi công cụ tự nối Figma theo cách riêng. Figma có hướng dẫn chính thức cho từng loại.

| Agent | Cách nối Figma |
|---|---|
| Claude desktop app | Settings → Connectors → Figma; thêm plugin Figma để có bộ skill `figma-*` |
| Claude Code | cài plugin Figma (gồm máy chủ MCP và skill), hoặc thêm máy chủ `https://mcp.figma.com/mcp` |
| Gemini CLI | extension Figma cho Gemini CLI, hoặc thêm máy chủ MCP của Figma |
| Codex | thêm máy chủ MCP của Figma theo hướng dẫn "Codex CLI and Figma" của Figma |
| Cursor | gõ `/add-plugin figma` trong ô chat của agent |
| Antigravity | Figma có trong Plugin Marketplace của Antigravity |
| Gemini app | trong danh sách Connected Apps hiện có Canva, Adobe…; chưa thấy Figma |

Tracker (Jira, Linear) và kho tài liệu (Confluence, Notion, Google Drive) cũng làm tương tự: mỗi công cụ một cách nối, nhưng tên gọi
trong skill vẫn là "connector của tracker", "connector Figma". Thiếu connector, agent phải nói rõ cần nối gì, không tự đoán nội dung.

Lưu ý quyền: tài khoản Figma dùng cho agent chỉ nên có quyền **xem** thư viện design system và quyền **sửa** ở file làm việc. Đây là
bức tường thật cho mọi agent, vì luật trong workspace chỉ là chữ.

## 5. App chat không mở được thư mục

Gemini app, ChatGPT và các app chat tương tự không đọc được thư mục trên máy, nên không làm được các bước cần ghi file (tiến độ, bằng
chứng, kiến thức). Có thể dùng chúng cho việc nhỏ lẻ — động não ý tưởng, viết lại câu chữ, tra cứu — với điều kiện:
- Nếu app có chỗ đặt hướng dẫn riêng (Project, Gem, custom instructions, skill), tải lên 6 file trong `.agents/rules/` và `SKILL.md`
  của skill cần dùng.
- Kết quả phải được chép về workspace (vào `.ai/work/<VIỆC>/` hoặc `source_output/`), nếu không thì phiên sau không ai biết.
- Không dán dữ liệu dự án chưa công bố hay ghi chép nghiên cứu vào app chưa được công ty cho phép.

Gemini app đang thay đổi nhanh: Gems chuyển dần sang dạng skill và plugin trong cuối năm 2026. Kiểm lại trước khi viết hướng dẫn cho
team.

## 6. Cho người bảo trì workspace

- **Chỉ sửa trong `.agents/`.** Không sửa `.claude/rules` hay `.claude/skills` bằng tay; chúng bị ghi đè mỗi lần đồng bộ.
- Sau mỗi lần sửa luật hoặc skill, chạy trong Git Bash: `bash dong-bo-agent.sh`, rồi commit cả `.agents/` lẫn `.claude/`.
- Kiểm nhanh xem hai bên có khớp không: `bash dong-bo-agent.sh --kiem`.
- Thêm một agent mới: chỉ cần một "cửa vào" trỏ về `.agents/`; không chép luật.
- Designer không cần biết git. Người bảo trì giữ repo; designer nhận thư mục qua bản sao (clone sẵn giúp, hoặc thư mục đồng bộ
  OneDrive/Google Drive). Đừng để hai người cùng sửa một việc trong `.ai/work/` ở hai bản sao khác nhau.

## 7. Nguồn

- Gemini CLI — Agent Skills: https://geminicli.com/docs/cli/skills/ và https://geminicli.com/docs/cli/creating-skills/
- Gemini CLI — GEMINI.md và nạp file bằng @: https://geminicli.com/docs/cli/gemini-md/
- Codex — Agent Skills: https://developers.openai.com/codex/skills
- Cursor — Agent Skills: https://cursor.com/docs/skills
- Claude Code — Skills: https://code.claude.com/docs/en/skills ; yêu cầu hỗ trợ `.agents/skills`: https://github.com/anthropics/claude-code/issues/31005
- Figma MCP server: https://help.figma.com/hc/en-us/sections/39166717350935-Figma-MCP-server ; https://github.com/figma/mcp-server-guide
- Gemini app — Connected Apps: https://support.google.com/gemini/answer/13695044
