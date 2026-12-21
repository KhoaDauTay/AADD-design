# Workspace thiết kế — điểm vào cho agent

Thư mục này là **workspace** của một designer, không phải một file thiết kế hay một repo. Nó chứa luật, skill, mẫu, bộ nhớ, kiến
thức và trạng thái công việc, để agent làm việc như một designer cẩn thận: kiểm nguồn, lập phương án trước khi vẽ, để lại bằng
chứng, và dừng ở những chỗ người phải quyết. Mỗi dự án là một phần bên trong (`projects/<tên>/`). Khái niệm và từ khoá: `README.md`.

## Môi trường
- Designer thường dùng **Claude desktop app**, thêm thư mục này vào cuộc trò chuyện. Có thể không có git, không có Claude Code,
  không có Python trên máy. Đừng đòi hỏi các thứ đó; mọi bước phải làm được chỉ bằng việc đọc/ghi file và các connector.
- Figma được dùng qua **connector Figma** (đọc ảnh chụp, cấu trúc, biến, thư viện; ghi khung mới). Tracker (Jira, Linear…) và tài
  liệu (Confluence, Notion, Google Drive) cũng qua connector, nếu designer đã kết nối. Thiếu connector cần thiết → nói rõ cần kết
  nối cái gì, đừng đoán nội dung.
- Nếu có skill Figma của plugin (ví dụ `figma-use`), nạp nó trước lần ghi Figma đầu tiên.

## Tôi đang ở đâu?
`.claude/` = luật của Owner (agent đề xuất, không tự sửa). `.ai/` = nơi agent ghi. Các thư mục còn lại = tài liệu cho người.

| Đường dẫn | Nội dung |
|---|---|
| `.claude/rules/` | Luôn nạp: nguyên tắc (`00`), nguồn sự thật (`01`), **quy trình** (`02`), persona (`03`); `kit/thiet-ke.md` luật nghề |
| `.claude/skills/` | Mỗi bước một skill, cộng các skill tra cứu |
| `.claude/governance/muc-tu-chu.md` | Bảng TỰ LÀM / LÀM RỒI BÁO / HỎI TRƯỚC / CẤM |
| `projects/<tên>/` | Gói dự án: file Figma, thư viện, nguồn sự thật, quy định riêng. Mẫu: `projects/_mau/` |
| `.ai/work/<VIỆC>/` | Trạng thái một việc: `task.md`, `plan.md`, `decisions.md`, `progress.md`. Mẫu ở `_template/` |
| `.ai/intake/<MÃ>/` | Bản ticket/brief đã lấy về, có ngày. Là việc cần làm, không phải sự thật |
| `.ai/knowledge/` | Kiến thức đã đối chiếu: sản phẩm đang chạy, design system, insight nghiên cứu |
| `.ai/memory/` | Bài học có ngày (`MEMORY.md` nạp mỗi phiên). Manh mối, không phải sự thật |
| `.ai/archive/` | Việc đã xong hoặc bỏ. Không bao giờ dùng làm ngữ cảnh |
| `source_input/` | Đầu vào chỉ đọc: `research/` (ghi chép nghiên cứu đã ẩn danh), `references/` (nguồn tham khảo có thẻ), `assets/`, `skill-library/` (skill bên ngoài đã duyệt, không nạp mặc định) |
| `source_output/<VIỆC>/` | Sản phẩm giao cho người (spec bàn giao, báo cáo nghiên cứu), không chứa ngữ cảnh AI |
| `docs/phuong-phap.md` | Phương pháp đằng sau workspace này |
| `docs/bo-skill-cho-designer.md` | Khảo sát skill, plugin, công cụ AI cho designer và cách chọn an toàn |

## Luồng việc
Một luồng, một file: `.claude/rules/02-quy-trinh.md`. Xem tất cả việc đang làm: skill `bang-viec`.

## Trước khi ghi gì vào Figma
0. Đọc trang liên quan trong `.ai/knowledge/` và gói dự án.
1. Chỉ ghi vào **trang làm việc của AI** trong file làm việc ghi ở `task.md` (tên trang `AI · <VIỆC>`), hoặc vào một file nháp
   mới. Không bao giờ sửa thư viện design system, không xoá hay ghi đè khung do người khác tạo.
2. Dùng component và biến (màu, chữ, khoảng cách) của thư viện; không tự vẽ lại thứ thư viện đã có.
3. Khi các nguồn trái nhau: `.claude/rules/01-nguon-su-that.md`.
