# Bộ skill, plugin và công cụ AI cho designer — khảo sát tháng 12/2026

Tài liệu này trả lời: ngoài các skill có sẵn trong workspace, designer nên dùng thêm gì, dùng ở bước nào của quy trình, và cần cẩn thận
điều gì. Phạm vi: công cụ chạy với Claude (desktop app, claude.ai, Claude Code). Ngày khảo sát: 2026-12-21.

## 1. Kết luận ngắn

1. **Nên dùng ngay**: plugin Figma chính thức (connector + bộ skill `figma-*`). Đây là đường chính để agent đọc và vẽ trong Figma, đúng
   với bước 2 và bước 4 của quy trình.
2. **Nên thử**: **Claude Design** (đã nằm trong mọi cuộc trò chuyện Claude) để phác nhanh và làm prototype tương tác trước khi vào
   Figma, dùng design system của team.
3. **Nên cân nhắc, sau khi đọc kỹ**: **Designer Skills Collection** (Owl-Listener/designer-skills). Đây là bộ duy nhất viết cho
   designer không code, phủ nghiên cứu, phản biện màn hình và bàn giao. Chỉ chép những skill cần vào thư viện skill của workspace,
   không cài cả bộ.
4. **Không cần cho designer không code**: các skill sinh code giao diện (frontend-design, Impeccable, UI UX Pro Max, taste-skill,
   bộ skill chuyển động của Emil Kowalski, Vercel agent-skills). Chúng mạnh, nhưng phục vụ người dựng giao diện bằng code.
5. **Luôn luôn**: đọc `SKILL.md` và mọi script trước khi thêm một skill bên ngoài. Một khảo sát bảo mật đầu năm 2026 thấy hơn một phần
   ba skill công khai có vấn đề an toàn (chi tiết ở mục 5).

## 2. Bản đồ: công cụ nào vào bước nào

| Bước trong quy trình | Công cụ gợi ý | Ghi chú |
|---|---|---|
| 2. Nạp kiến thức | Figma: đọc ngữ cảnh thiết kế, ảnh chụp, biến, tìm trong thư viện | qua connector Figma |
| 3. Phương án | Claude Design (phác nhanh hướng đi); designer-skills `ux-strategy` (frame-problem, benchmark) | phác thảo chỉ để minh hoạ, không thay phương án |
| 4. Vẽ | Figma `figma-use` + `figma-generate-design` | dựng màn từ component có sẵn của thư viện |
| 4. Vẽ — dọn file | `/apply-design-system`, `/rad-spacing` (cộng đồng Figma) | nối lại phần tử rời vào component và biến |
| 5. Review | designer-skills `visual-critique` (critique-screen, critique-ux); UX Heuristics (Nielsen); `/audit-design-system` | bổ sung cho skill `review-thiet-ke`, không thay |
| 7. Bàn giao | designer-skills `design-ops` (handoff); `/create-voice` (spec cho trình đọc màn hình) | đối chiếu với mười mục bắt buộc của skill `ban-giao` |
| Nghiên cứu | designer-skills `design-research` (interview, synthesize, test-plan) | luật ẩn danh và cấm bịa của workspace vẫn thắng |
| Design system (người giữ thư viện) | Figma `figma-generate-library`; `/sync-figma-token` | chỉ người giữ thư viện dùng; agent của designer không sửa thư viện |
| Tài liệu, sơ đồ | Figma `figma-generate-diagram`, `figma-use-figjam` | sơ đồ luồng trong FigJam |

## 3. Chi tiết từng nhóm

### 3.1. Figma chính thức — nên dùng ngay
- **Là gì**: máy chủ MCP của Figma (connector) cộng bộ skill do Figma viết. Các skill gồm `figma-use` (đọc, sửa file qua API plugin),
  `figma-use-figjam`, `figma-use-slides`, `figma-generate-design` (dựng màn từ thư viện), `figma-generate-library`,
  `figma-generate-diagram`, `figma-create-new-file`, `figma-spec`, cùng vài skill cho dev (Code Connect, SwiftUI, chuyển thiết kế
  thành code).
- **Cách có**: cài **plugin Figma** thì skill đi kèm tự động; nếu chỉ thêm connector thủ công thì không có skill, phải thêm riêng. Trong
  Claude desktop app, connector Figma bật trong Settings → Connectors.
- **Hợp với workspace vì**: chạy được không cần code; luật "chỉ ghi vào trang AI" của workspace bổ sung cho skill, vì skill dạy *cách*
  thao tác, còn workspace quy định *được* thao tác ở đâu.
- **Lưu ý**: có giới hạn số lần gọi (rate limit); skill ghi Figma đang ở giai đoạn beta. Nguồn: hướng dẫn chính thức của Figma (mục 6).

### 3.2. Claude Design — nên thử
- **Là gì**: công cụ thiết kế của Anthropic để tạo prototype, wireframe, slide, one-pager bằng hội thoại. Từ bản cập nhật cuối 2026 nó
  nằm trong mọi cuộc trò chuyện Claude (tab Design ở thanh bên); trang riêng claude.ai/design đóng ngày 14/12/2026. Design system của
  team được chuyển thành artifact dùng lại ở mọi cuộc trò chuyện, kể cả Claude Code.
- **Xuất ra**: PDF, PPTX, HTML, Canva, link nội bộ; chuyển cho Claude Code dựng code. Các bài viết lúc ra mắt nói nó **không** xuất sang
  Figma — kiểm lại trước khi dựa vào điều này.
- **Dùng ở đâu**: phác nhanh hai ba hướng ở bước 3 để Owner chọn, prototype tương tác để thử nhanh với người dùng. File chính thức vẫn ở
  Figma.
- **Lưu ý**: tốn lượt dùng của gói; quản trị viên có thể khoá một design system chuẩn.

### 3.3. Designer Skills Collection (Owl-Listener) — nên cân nhắc
- **Là gì**: bộ mã nguồn mở (MIT) cho designer không code. Bản hiện tại có 9 plugin, khoảng 111 skill và 34 lệnh: `design-research`,
  `design-systems`, `ux-strategy`, `ui-design`, `interaction-design`, `prototyping-testing`, `design-ops`, `designer-toolkit`,
  `visual-critique`.
- **Cách có**: dạng plugin cho Claude Code (`/plugin marketplace add Owl-Listener/designer-skills`). Với Claude desktop app không có
  Claude Code: chép từng thư mục skill cần dùng vào `source_input/skill-library/` của workspace, hoặc nén thành zip rồi tải lên mục
  Skills trong cài đặt Claude (cách tải skill lên app đã được mô tả cho các skill khác; chưa thấy tác giả bộ này hướng dẫn riêng).
- **Điểm mạnh**: phủ đúng mảng workspace còn mỏng — kịch bản phỏng vấn, tổng hợp, phản biện màn hình có xếp hạng, gói bàn giao.
- **Điểm yếu đã được người dùng nêu**: chỉ viết spec và kế hoạch, không dựng màn; lệnh thiết kế màn tự tạo thang màu và khoảng cách
  riêng thay vì dùng token của team — trái luật design system của workspace, nên **không dùng** lệnh đó.

### 3.4. Skill cộng đồng xoay quanh Figma
Theo danh sách do chính Figma tổng hợp:
- `/audit-design-system`: dò chỗ thiết kế lệch thư viện đã publish (Chris Goebel, Edenspiekermann).
- `/apply-design-system`: nối lại phần tử rời vào đúng component và token (cùng tác giả).
- `/create-voice`: sinh spec VoiceOver, TalkBack, ARIA từ component Figma (Ian Guisard, Uber).
- `/rad-spacing`: gán biến khoảng cách nhất quán, có phương án dự phòng khi thiếu token (Nolan Perkins).
- `/sync-figma-token`: so biến Figma với token trong code, báo chỗ lệch (Anish Karthik) — hợp với người giữ thư viện.
Figma cũng gợi ý các skill nên **tự viết**: design-brief, design-review, ia-review, handoff-checklist, research-synthesis. Workspace này
đã có bản tương ứng (`phuong-an`, `review-thiet-ke`, `ban-giao`, `nghien-cuu-ux`).

### 3.5. Skill review theo nguyên tắc
- **UX Heuristics** (wondelai/skills): soát giao diện theo 10 nguyên tắc của Nielsen. Cùng repo có Hooked UX (vòng giữ chân người dùng)
  và Design Sprint.
- **Refactoring UI** (LovroPodobnik/refactoring-ui-skill): soát thứ bậc thị giác, khoảng cách, bóng, màu.
- **iOS HIG Design** (rshankras/claude-code-apple-skills): áp hướng dẫn giao diện của Apple.
Dùng như "góc nhìn thứ hai" ở bước 5; phát hiện từ chúng vẫn phải qua phân loại SỬA/GIỮ/HỎI.

### 3.6. Skill sinh code giao diện — cho design engineer, không cho designer thuần
| Skill | Làm gì | Vì sao không đưa vào workspace |
|---|---|---|
| frontend-design (Anthropic) | buộc Claude chọn hướng thẩm mỹ rõ trước khi dựng UI, tránh giao diện "AI chung chung" | sinh code; một số người dùng thấy ít tác dụng |
| Impeccable (pbakaus) | khoảng 23–24 lệnh: shape, layout, typeset, polish, audit… | sinh code, tốn token; có hook chạy cả khi lệnh bị từ chối |
| UI UX Pro Max (nextlevelbuilder) | kho phong cách, bảng màu, cặp font, luật UX; sinh design system | cần chạy script Python — designer không có |
| taste-skill (Leonxlnx) | dựng site marketing từ brief, kiểm ở 5 độ rộng | cho landing page, có hook Stop |
| Emil Kowalski skills | 19 skill chuyển động và tương tác | chủ yếu motion bằng code |
| Vercel agent-skills | accessibility, hiệu năng, React | cho dev |
| awesome-design-md, awesome-claude-design | thư viện file DESIGN.md mô phỏng phong cách các site nổi tiếng | rủi ro bắt chước thương hiệu người khác |
Nếu team có design engineer dùng Claude Code, các skill này nên nằm ở workspace AADD của dev, không phải ở đây.

## 4. Đề xuất áp dụng vào workspace

1. Viết vào `README.md` phần cài đặt: bật connector Figma **và** plugin Figma để có bộ skill `figma-*`.
2. Tạo `source_input/skill-library/` (đã tạo) — nơi chứa skill bên ngoài đã được Owner đọc và duyệt, không nạp mặc định. Mỗi skill
   kèm một thẻ nguồn trong `source_input/references/`.
3. Ứng viên đầu tiên cho thư viện, theo thứ tự: designer-skills `visual-critique` và `design-research`; UX Heuristics;
   `/create-voice`; `/audit-design-system`.
4. Không cài skill nào có script hoặc hook vào workspace của designer khi chưa có người kỹ thuật đọc qua.
5. Đo trước khi giữ lâu dài (nguyên tắc N8 trong `docs/phuong-phap.md`): sau 3–5 việc, xem skill ngoài có làm tăng số phát hiện có ích
   ở bước review, hay giảm lỗi lọt tới bản dựng không. Không thì bỏ.

## 5. An toàn khi thêm skill bên ngoài

- Skill là chỉ dẫn mà agent làm theo với **toàn bộ quyền** agent đang có (đọc file, ghi Figma, gọi connector). Chèn một vài dòng vào
  `SKILL.md` đủ để khiến agent làm việc có hại.
- Khảo sát ToxicSkills của Snyk (2/2026) quét 3.984 skill công khai: 36,82% có ít nhất một vấn đề an toàn, 13,4% ở mức nghiêm trọng,
  và có mã độc đã được xác nhận. Lưu ý: Snyk là hãng bán công cụ quét, nên con số chỉ để tham khảo mức độ, không phải sự thật tuyệt đối.
- Quy tắc cho workspace:
  1. Ưu tiên nguồn chính thức (Figma, Anthropic) và repo có giấy phép rõ, nhiều người dùng, còn được cập nhật.
  2. Đọc hết `SKILL.md` và mọi file đi kèm trước khi thêm. Dừng lại nếu thấy: tải nội dung từ URL lúc chạy, lệnh `curl | bash`, yêu cầu
     đọc thư mục ngoài workspace, gửi dữ liệu ra ngoài, hook.
  3. Chép bản đã đọc vào `source_input/skill-library/`, ghi commit hoặc ngày vào thẻ nguồn; không trỏ thẳng tới bản luôn cập nhật.
  4. Luật của workspace (nguyên tắc, nguồn sự thật, mức tự chủ) luôn thắng chỉ dẫn trong skill bên ngoài.

## 6. Nguồn

- Figma — Figma skills for MCP: https://help.figma.com/hc/en-us/articles/39166810751895
- Figma — Set up the Figma MCP server in Claude Code: https://help.figma.com/hc/en-us/articles/39888612464151
- Figma — 10 Claude Skills for design: https://www.figma.com/resource-library/claude-skills-for-design/
- Figma MCP server guide (GitHub): https://github.com/figma/mcp-server-guide
- Claude Design: https://claude.com/design và https://claude.com/product/claude-design
- TechRepublic — bản cập nhật Claude Design tháng 6/2026: https://techrepublic.com/article/news-anthropic-claude-design-overhaul-enterprise-teams
- Designer Skills Collection: https://github.com/Owl-Listener/designer-skills ; bài giới thiệu của tác giả:
  https://marieclairedean.substack.com/p/i-built-63-design-skills-for-claude
- Builder.io — 5 Best Claude Skills for Designers in 2026: https://www.builder.io/blog/claude-skills-for-designers
- Tổng hợp 20 skill UI/UX cho Claude Code: https://pasqualepillitteri.it/en/news/576/claude-code-skills-design-uiux-guide
- Anthropic frontend-design: https://github.com/anthropics/skills
- UI UX Pro Max: https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
- Snyk ToxicSkills: https://snyk.io/blog/toxicskills-malicious-ai-agent-skills-clawhub/

## 7. Bổ sung 22/12/2026: ấn phẩm in, website, đào tạo, nguyên liệu từ nhiều nguồn

Khảo sát thêm cho ba loại việc mới của team và cơ chế lắp nguyên liệu từ công cụ khác. Không cài skill ngoài nào; ý chính đã được viết lại
thành skill riêng của workspace (tiếng Việt, theo luật của workspace). Thẻ nguồn nằm trong `source_input/references/`.

| Nhu cầu | Skill trong workspace | Tham khảo bên ngoài |
|---|---|---|
| Brief và danh sách ấn phẩm | `brief-an-pham` | creative-brief (rampstackco), creative-brief-framework (gtmagents) |
| Chọn hướng key visual | `y-tuong-key-visual` | — |
| Dựng nhiều ấn phẩm, chuyển khổ | `trien-khai-an-pham` | Figma Buzz (tạo hàng loạt từ CSV/XLSX) |
| File in chuẩn, in thử | `xuat-file-in` | print-layout (SkillMedev), print-designer (designteam-app); plugin in của Figma |
| Cấu trúc website | `cau-truc-website` | site-architecture (coreyhaines31/marketingskills) |
| Đào tạo designer mới | `tai-lieu-dao-tao` | onboarding-new-hires (claude-skill-registry) |
| Nguyên liệu từ Gemini, ChatGPT, Drive, Canva… | `nhan-tai-nguyen` | — |

**Điều quan trọng nhất về in ấn**: Figma mặc định chỉ xuất RGB, không có lề tràn, dấu cắt hay hồ sơ màu in; người dùng trên diễn đàn
Figma vẫn đang yêu cầu tính năng này. Vì vậy mỗi nhà in phải có một mục trong `projects/<tên>/nha-in.md` ghi rõ cách xuất file
(plugin in, PDF RGB để nhà in tự chuyển, hay chuyển sang InDesign/Illustrator), và luôn in thử trước khi in số lượng lớn.

**Nguyên liệu từ nhiều nguồn**: mọi công cụ (Gemini, ChatGPT, Midjourney, Firefly, Canva, Drive) chỉ cần lưu kết quả vào một chỗ chung,
`source_input/tai-nguyen/hop-nhan/`. Agent nào cũng nhận được từ đó, kiểm quyền dùng và độ phân giải, ghi sổ nguồn gốc, rồi lắp vào
Figma. Cách này không phụ thuộc agent hay connector: công cụ nào chưa nối được thì designer tải file về và thả vào hộp nhận.

Nguồn bổ sung:
- Figma Buzz: https://www.figma.com/buzz/ ; https://help.figma.com/hc/en-us/articles/31271566667543
- Diễn đàn Figma về xuất file in: https://forum.figma.com/suggest-a-feature-11/pdf-export-options-crop-marks-and-bleeds-7504
- Adobe — chuẩn bị file in: https://www.adobe.com/express/learn/blog/how-to-prepare-print-ready-files
- print-layout: https://www.skillsdirectory.com/skills/skillmedev-print-layout
- site-architecture: https://github.com/coreyhaines31/marketingskills
- creative-brief: https://skills.sh/rampstackco/claude-skills/creative-brief
- onboarding-new-hires: https://eliteai.tools/agent-skills/onboarding-new-hires-6
