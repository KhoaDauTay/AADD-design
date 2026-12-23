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
.agents/skills/    ← BẢN GỐC của 30 skill
AGENTS.md          ← cửa vào cho Codex, Cursor và các agent theo chuẩn AGENTS.md: bảo agent đọc 6 file luật
GEMINI.md          ← cửa vào cho Gemini: nạp AGENTS.md và 6 file luật bằng dấu @
CLAUDE.md          ← cửa vào cho Claude: nạp AGENTS.md và bộ nhớ
.claude/rules, .claude/skills  ← BẢN CHÉP cho Claude, có sẵn trong gói, không sửa tay
```

Vì sao Claude cần bản chép? Thư mục `.agents/skills/` là nơi chuẩn chung mà Gemini CLI, Codex và Cursor đều đọc, nhưng đến thời điểm
kiểm, Claude Code vẫn chỉ đọc `.claude/skills/` (đây là một yêu cầu tính năng đang mở trên GitHub của Claude Code). Claude desktop app
khi thêm thư mục cũng nạp `.claude/rules/` và `.claude/skills/`. Gói đã có sẵn bản chép này; chỉ khi sửa luật hoặc skill mới
cần bấm đúp `cap-nhat-claude.bat` để chép lại.

## 2. Agent nào đọc gì

| Agent | Đọc luật từ | Đọc skill từ | Ghi chú |
|---|---|---|---|
| **Claude desktop app** (thêm thư mục vào chat) | `CLAUDE.md`, `.claude/rules/` | `.claude/skills/` | Dễ nhất cho designer: có giao diện, không cần terminal |
| **Claude Code** | `CLAUDE.md`, `.claude/rules/` | `.claude/skills/` | Chạy trong terminal hoặc VS Code |
| **Gemini CLI** | `GEMINI.md` (nạp file qua dấu @) | `.agents/skills/` | Chạy trong terminal. Từ 18/6/2026 chỉ còn cho gói doanh nghiệp và khoá API, không còn cho Gmail cá nhân. Bản cũ có thể phải bật tính năng skill trong cài đặt; gõ `/skills list` để kiểm |
| **Codex** (app, CLI, IDE) | `AGENTS.md` | `.agents/skills/` | `AGENTS.md` không tự nạp file khác, nên nó ra lệnh cho agent đọc 6 file luật ngay đầu phiên |
| **Cursor** | `AGENTS.md` | `.agents/skills/` | Cursor cũng đọc `.claude/skills/`, nên mỗi skill có thể hiện hai lần — cùng nội dung, chọn cái nào cũng được |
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

## 6. Khi muốn sửa luật hoặc skill

- **Chỉ sửa trong `.agents/`**, rồi bấm đúp `cap-nhat-claude.bat` và mở cuộc trò chuyện mới. `.claude/rules` và `.claude/skills` bị ghi đè
  mỗi lần chép.
- Thêm một agent mới: chỉ cần một "cửa vào" trỏ về `.agents/`; không chép luật.
- Mỗi người một thư mục riêng. Đừng để hai người cùng sửa một việc trong `.ai/work/` ở hai bản sao khác nhau.

## 7. Gọi ai thì người đó vẽ

| Bạn nói | Ai làm |
|---|---|
| "Claude vẽ bộ icon" | Claude vẽ hình vector, sửa được trong Figma |
| "Gemini vẽ ấm trà trên thềm nắng" | Gemini hoặc AI Studio vẽ ảnh; Claude viết câu lệnh, soát, ghép chữ |
| "Cả hai cùng vẽ, mình chọn" | cùng một đề, hai bản đặt cạnh nhau |
| "Gemini vẽ nền, Claude ghép chữ" | chia phần rồi ghép lại |

Mọi agent đọc chung một đề bài trong thư mục việc và để hình cùng một chỗ, tên file có ghi ai vẽ. Vì vậy bắt đầu bằng Claude rồi mở Gemini CLI làm tiếp cũng được.
Gemini app và AI Studio không mở được thư mục, nên có sẵn đoạn hướng dẫn dán một lần: `docs/gemini-ve-anh.md`.

Gemini vẽ bằng một trong hai cách:

| | Dán tay | Tự động |
|---|---|---|
| Bạn làm | dán câu lệnh, thả ảnh vào chat | lập khoá một lần, đồng ý số ảnh và giá |
| Tốn tiền | theo gói Gemini của bạn | có, khoảng 0,05 USD một ảnh cỡ 2K (giá xem ngày 24/12/2026) |
| Đã thử | cách nhận ảnh vào workspace | phần gọi lệnh thử với máy chủ giả; **chưa vẽ ảnh thật** |

- Ở Việt Nam, ảnh tải từ app Gemini có dấu mờ nhìn thấy được, trừ gói Ultra.
- Bản không trả phí: Google có thể dùng nội dung bạn gửi để cải thiện sản phẩm. Đừng gửi ảnh khách hay sản phẩm chưa ra mắt.

## 8. App Claude và Claude Code khác gì nhau

Tab **Code** trong app chính là Claude Code có giao diện, nên workspace chạy như nhau. Khác nhiều là **Cowork** và **Chat**.

| | App, tab Code | Claude Code trong terminal | App, Cowork | App, Chat |
|---|---|---|---|---|
| Tự đọc luật của thư mục (`CLAUDE.md`) | có | có | tài liệu không nói có; phải dặn đọc `AGENTS.md` | không |
| Tự nạp skill trong thư mục | có | có | không, dùng skill bật trên tài khoản | không |
| Thêm thư mục thứ hai | **+ → Add folder** | `--add-dir` | trong cài đặt dự án | không |
| Kết nối (Figma…) | bấm nút | cài bằng lệnh; dùng chung phần khai trong file cấu hình | theo tài khoản | theo tài khoản |
| Hợp với | **designer** | người quen gõ lệnh | việc giấy tờ | hỏi đáp nhanh |

Tab Code và terminal dùng chung cài đặt và mở tiếp được phiên của nhau, nhưng là hai bản cài riêng: cập nhật bên này không cập nhật bên kia. Theo tài liệu đọc ngày
24/12/2026; phần Cowork chưa tự thử.

## 9. Nguồn

- App và terminal: https://code.claude.com/docs/en/desktop ; luật: https://code.claude.com/docs/en/memory ; skill: https://code.claude.com/docs/en/skills ; Cowork: https://claude.com/docs/cowork/overview

- Gemini vẽ ảnh: https://ai.google.dev/gemini-api/docs/image-generation ; giá: https://ai.google.dev/gemini-api/docs/pricing ; điều khoản: https://ai.google.dev/gemini-api/terms
- App Gemini, ảnh và dấu mờ: https://support.google.com/gemini/answer/14286560

- Gemini CLI — Agent Skills: https://geminicli.com/docs/cli/skills/ và https://geminicli.com/docs/cli/creating-skills/
- Gemini CLI — GEMINI.md và nạp file bằng @: https://geminicli.com/docs/cli/gemini-md/
- Codex — Agent Skills: https://developers.openai.com/codex/skills
- Cursor — Agent Skills: https://cursor.com/docs/skills
- Claude Code — Skills: https://code.claude.com/docs/en/skills ; yêu cầu hỗ trợ `.agents/skills`: https://github.com/anthropics/claude-code/issues/31005
- Figma MCP server: https://help.figma.com/hc/en-us/sections/39166717350935-Figma-MCP-server ; https://github.com/figma/mcp-server-guide
- Gemini app — Connected Apps: https://support.google.com/gemini/answer/13695044
