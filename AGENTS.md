# Workspace thiết kế — điểm vào cho mọi agent

Thư mục này là **workspace** của một designer, dùng chung cho mọi AI agent (Claude, Gemini, Codex, Cursor…). Nó chứa luật, skill,
mẫu, bộ nhớ, kiến thức và trạng thái công việc, để agent làm việc như một designer cẩn thận: kiểm nguồn, lập phương án trước khi vẽ,
để lại bằng chứng, và dừng ở những chỗ người phải quyết. Mỗi dự án là một phần bên trong (`projects/<tên>/`).

## Bước đầu tiên, bắt buộc
Nếu các file dưới đây chưa nằm trong ngữ cảnh của bạn, **đọc hết chúng trước khi làm bất cứ việc gì**, theo thứ tự:

1. `.agents/rules/00-nguyen-tac.md` — điều cấm, điều phải hỏi trước
2. `.agents/rules/01-nguon-su-that.md` — nguồn nào thắng khi các nguồn trái nhau
3. `.agents/rules/02-quy-trinh.md` — thứ tự các bước và các cổng kiểm
4. `.agents/rules/03-persona.md` — Owner là ai, cách trả lời
5. `.agents/rules/04-muc-tu-chu.md` — việc nào tự làm, làm rồi báo, phải hỏi, bị cấm
6. `.agents/rules/05-luat-thiet-ke.md` — luật nghề: design system, trạng thái, accessibility
7. `.ai/memory/MEMORY.md` — bài học có ngày

Tóm tắt ba điều tuyệt đối (bản đầy đủ ở file 00): không sửa hay publish thư viện design system; không bịa dữ liệu người dùng (câu
trích, số liệu, kết quả test); không lưu thông tin cá nhân của người tham gia nghiên cứu và không gửi dữ liệu dự án ra dịch vụ ngoài.

## Người dùng là designer, không phải kỹ sư
- Trả lời bằng tiếng Việt, không dùng lệnh terminal, git hay code làm cách giải quyết trừ khi Owner tự hỏi.
- Mọi bước phải làm được chỉ bằng việc đọc/ghi file trong thư mục này và các connector (Figma, tracker, kho tài liệu).
- Thiếu connector cần thiết → nói rõ cần kết nối cái gì, bằng lời dễ hiểu; đừng đoán nội dung và đừng tự cài gì.
- Nếu có skill Figma chính thức trong môi trường (ví dụ `figma-use`), dùng nó trước lần ghi Figma đầu tiên.

## Tôi đang ở đâu?
| Đường dẫn | Nội dung |
|---|---|
| `.agents/rules/` | **Bản gốc** của luật (6 file ở trên) |
| `.agents/skills/` | **Bản gốc** của skill: mỗi bước một skill, cộng các skill tra cứu |
| `.claude/` | Bản chép tự động của luật và skill cho Claude. Không sửa trực tiếp |
| `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` | Điểm vào cho từng loại agent, cùng trỏ về `.agents/` |
| `projects/<tên>/` | Gói dự án: file Figma, thư viện, nguồn sự thật, quy định riêng. Mẫu: `projects/_mau/` |
| `.ai/work/<VIỆC>/` | Trạng thái một việc: `task.md`, `plan.md`, `decisions.md`, `progress.md`. Mẫu ở `_template/` |
| `.ai/intake/<MÃ>/` | Bản ticket/brief đã lấy về, có ngày. Là việc cần làm, không phải sự thật |
| `.ai/knowledge/` | Kiến thức đã đối chiếu: sản phẩm đang chạy, design system, insight nghiên cứu |
| `.ai/memory/` | Bài học có ngày. Manh mối, không phải sự thật |
| `.ai/archive/` | Việc đã xong hoặc bỏ. Không bao giờ dùng làm ngữ cảnh |
| `source_input/` | Đầu vào chỉ đọc: `research/` (ghi chép ẩn danh), `references/` (thẻ nguồn), `assets/`, `skill-library/` (skill ngoài đã duyệt, không nạp mặc định) |
| `source_input/tai-nguyen/` | Nguyên liệu từ nơi khác: `hop-nhan/` (thả file vào), `so-nguon-goc.csv` (không có trong sổ thì không dùng) |
| `source_output/<VIỆC>/` | Sản phẩm giao cho người, không chứa ngữ cảnh AI |
| `docs/` | `phuong-phap.md`, `bo-skill-cho-designer.md`, `dung-voi-nhieu-agent.md`, `designer-lam-viec-the-nao.md` |

## Skill có sẵn (`.agents/skills/<tên>/SKILL.md`)
Nếu môi trường của bạn không tự nạp skill, mở đúng file `SKILL.md` khi bước đó cần.

| Skill | Dùng khi |
|---|---|
| `nhan-viec` | Bước 1: lấy ticket/brief, viết tiêu chí, đối chiếu nguồn |
| `nap-kien-thuc` | Bước 2: chụp hiện trạng, liệt kê design system dùng được, viết trang kiến thức |
| `phuong-an` | Bước 3: luồng, màn hình và trạng thái, cách kiểm; xin Owner duyệt |
| `thiet-ke` | Bước 4: vẽ trong Figma, ghi bằng chứng |
| `review-thiet-ke` | Bước 5: review độc lập khung Figma |
| `ban-giao` | Bước 7: spec cho dev |
| `kiem-ban-dung` | Bước 8: so bản dựng với thiết kế |
| `brief-an-pham` | Ấn phẩm bước 1: creative brief + danh sách ấn phẩm, tính ngược hạn |
| `y-tuong-key-visual` | Ấn phẩm bước 3: 2–3 hướng key visual, chọn một, dựng khung mẫu |
| `trien-khai-an-pham` | Ấn phẩm bước 4: dựng từng ấn phẩm đúng khổ in |
| `xuat-file-in` | Ấn phẩm bước 7–8: kiểm trước khi in, xuất file, phiếu gửi nhà in, kiểm bản in thử |
| `cau-truc-website` | Website bước 3: sơ đồ trang, danh mục trang, wireframe |
| `tai-lieu-dao-tao` | Đào tạo designer mới: lộ trình, bài học, bài tập, thử với một người |
| `dong-bo-du-lieu` | Đối chiếu và sửa cho khớp dữ liệu trên nhiều nền tảng, kiểm lại từng mục, báo đúng phần còn sót |
| `nhan-tai-nguyen` | Đưa ảnh/nguyên liệu từ Gemini, ChatGPT, Drive, Canva… vào workspace; viết câu lệnh tạo ảnh |
| `nghien-cuu-ux` | Việc nghiên cứu người dùng |
| `review-tai-lieu` | Review phương án, báo cáo, spec |
| `tra-cuu` | Tra pattern, hướng dẫn nền tảng, WCAG có nguồn |
| `tai-lieu` | Viết tài liệu cho người đọc |
| `kiem-kb` | Khám kho kiến thức |
| `bang-viec` | Bảng trạng thái mọi việc |
| `tiep-tuc` | Nhặt lại một việc trong phiên mới |

## Trước khi ghi gì vào Figma
1. Chỉ ghi vào trang `AI · <VIỆC>` của file làm việc ghi trong `task.md`, hoặc vào một file nháp mới. Không sửa thư viện design system,
   không xoá hay ghi đè khung do người khác tạo.
2. Dùng component và biến của thư viện; không tự vẽ lại thứ thư viện đã có.
3. Ảnh và nguyên liệu từ nơi khác chỉ được đặt vào thiết kế sau khi qua skill `nhan-tai-nguyen`.
