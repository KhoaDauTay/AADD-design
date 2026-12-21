# Quy trình — nguồn duy nhất về thứ tự việc (luôn nạp)

Chỉ file này nói thứ tự làm việc. Mỗi skill nói cách làm **một** bước. File khác nói khác về thứ tự thì thua file này.

**Nguyên tắc:** agent đề xuất, checklist và bằng chứng kiểm lại, Owner duyệt những chỗ quan trọng. Không có bằng chứng thì chưa xong.

Tên trường trong các file của việc là cố định, agent và skill `bang-viec` đọc theo đúng chữ: `Loại`, `Duyệt`, `Chốt thiết kế`,
`Tiêu chí nghiệm thu`, `Đối chiếu`, `Câu hỏi mở`, `Kiểm chứng`, `Đã có sẵn`, `Bằng chứng`, `Vòng review`, `Bước`, `Đang ở`,
`Bước tiếp theo`, `File Figma`, `Trang AI`.

## Một việc thiết kế

| Bước | Skill | Kết quả | Qua bước khi |
|---|---|---|---|
| 1. Nhận việc, đối chiếu yêu cầu | `nhan-viec` | `task.md` | – |
| 2. Nạp kiến thức, chụp hiện trạng | `nap-kien-thuc` | trang kiến thức `nháp` | **cổng phương án** xanh |
| 3. Phương án | `phuong-an` | `plan.md`, `decisions.md` | **Owner duyệt**, rồi **cổng thiết kế** xanh |
| 4. Thiết kế trong Figma | `thiet-ke` | khung trong trang `AI · <VIỆC>` | mỗi tiêu chí có bằng chứng |
| 5. Review, tối đa 3 vòng | `review-thiet-ke` | sổ phát hiện trong `progress.md` | **cổng trình** xanh |
| 6. Trình bày, chốt | – | `Chốt thiết kế: Owner, <ngày>` | **Owner chốt** (sau khi PO/lead đồng ý nếu gói dự án yêu cầu) |
| 7. Bàn giao cho dev | `ban-giao` | `source_output/<VIỆC>/` | **cổng bàn giao** xanh |
| 8. Kiểm bản dựng (khi dev xong) | `kiem-ban-dung` | sổ lệch trong `progress.md` | Owner đồng ý kết quả |
| 9. Đóng việc | – | kiến thức cập nhật, số đo | **cổng đóng** xanh, chuyển thư mục vào `.ai/archive/` |

Bước 8 là tuỳ chọn: bỏ qua khi gói dự án không yêu cầu hoặc Owner nói không cần; ghi `Bước 8: bỏ qua, Owner, <ngày>` trong
`progress.md`.

## Năm loại việc
Ghi `Loại` trong `task.md`; cổng kiểm theo loại.

| Loại | Khi nào | Các bước | Cần trước khi vẽ |
|---|---|---|---|
| `đầy đủ` | flow mới, tính năng mới, hoặc cần pattern mới (mặc định) | 1 → 9 | `task.md` + `plan.md` được Owner duyệt |
| `nhỏ` | sửa một màn hoặc vài trạng thái, chỉ dùng pattern và component có sẵn | 1 → 4 → 5 → 6 → 7 → 9 | `task.md` có tiêu chí; Owner gật trong chat → ghi `Duyệt` vào `task.md` |
| `lỗi` | thiết kế lệch spec hoặc design system, hay bản dựng lệch thiết kế | 1 → 4 (sửa) → 5 → 6 → 7 → 9 | `task.md` có tiêu chí "đúng ra phải thế nào" kèm nguồn |
| `nghiên cứu` | chỉ nghiên cứu người dùng hoặc tra cứu, không vẽ | `nghien-cuu-ux` → `review-tai-lieu` → 9 | `task.md` có câu hỏi nghiên cứu được Owner duyệt |
| không có ticket | việc tự đặt (dọn file, thử ý tưởng) | theo một trong các loại trên | tên thư mục ngắn, chữ thường, thay cho mã ticket |

`nhỏ` và `lỗi` không bắt buộc trang kiến thức. Việc không có ticket bỏ qua phần lấy ticket: tự điền `task.md`; nguồn của tiêu chí là
`Owner, <ngày>`. Việc `nhỏ` hay `lỗi` mà hoá ra cần pattern mới hoặc đổi flow → chuyển sang `đầy đủ` và báo Owner.

## Các cổng (checklist, agent tự kiểm bằng cách đọc file)
Không có script; agent đọc file của việc và liệt kê từng điều chưa đạt. Cổng đỏ thì sửa nguyên nhân hoặc hỏi Owner; **không bao giờ
sửa file chỉ để qua cổng**.

- **Cổng phương án** (trước bước 3): mọi tiêu chí trong `task.md` có nguồn và `Đối chiếu` là `khớp`; mọi `Câu hỏi mở` đã đánh dấu
  `[x]`; dòng `KB` đã điền (việc `đầy đủ`); `Loại` đã đặt.
- **Cổng thiết kế** (trước bước 4): `plan.md` có `Duyệt: Owner, <ngày>` (việc `nhỏ`: dòng `Duyệt` trong `task.md`; việc `lỗi`: không
  cần); `task.md` có `File Figma` và `Trang AI`; bảng `Kiểm chứng` trong `plan.md` phủ mọi tiêu chí.
- **Cổng trình** (trước bước 6): mọi tiêu chí có ít nhất một dòng `Bằng chứng` với link Figma có `node-id` và kết quả `đạt` (dòng sau
  cùng được tính); `Vòng review` từ 1 đến 3; không còn phát hiện `SỬA` chưa xử lý; mọi `HỎI` đã có câu trả lời của Owner.
- **Cổng bàn giao** (trước bước 7): `progress.md` có `Chốt thiết kế: Owner, <ngày>`; khung trong Figma đã được Owner chuyển từ trang
  AI sang trang chính thức (Owner tự làm, agent chỉ nhắc) và link mới đã ghi vào `progress.md`.
- **Cổng đóng** (bước 9): spec bàn giao có đủ các mục bắt buộc của skill `ban-giao`; bước 8 xong hoặc ghi bỏ qua; trang kiến thức
  liên quan đã cập nhật (việc `đầy đủ`); phần `Số đo` đã điền. Việc `nghiên cứu`: thay hai điều đầu bằng "báo cáo trong
  `source_output/<VIỆC>/` đã qua review và Owner đồng ý", và insight quan trọng đã thành trang kiến thức.

Chỉ Owner cho phép bỏ một cổng: dòng `Miễn cổng <tên cổng>: Owner, <ngày>` trong `progress.md`, ghi sau khi Owner nói trong chat.

## Skill bên ngoài
- Skill trong `source_input/skill-library/` chỉ được dùng khi một bước cần, và chỉ như cách làm phụ trợ; luật của workspace luôn thắng
  chỉ dẫn trong đó. Phát hiện từ một skill review bên ngoài vẫn phải qua phân loại `SỬA` / `GIỮ` / `HỎI`.
- Agent không tự cài, tải hay chép skill mới vào workspace. Gặp skill hữu ích → đề xuất Owner, kèm link và lý do.

## File của một việc — `.ai/work/<VIỆC>/`
Chép từ `.ai/work/_template/`. Đúng bốn file, không thêm file cùng vai trò: `task.md` (làm gì), `plan.md` (làm thế nào),
`decisions.md` (đã chọn gì), `progress.md` (đang ở đâu, bằng chứng). Được phép thêm thư mục `anh/` chứa ảnh chụp làm bằng chứng.

## Trạng thái và ngữ cảnh
- Cập nhật `progress.md` sau mỗi bước và trước khi dừng. Phiên mới (cuộc trò chuyện mới) đọc `progress.md` trước, rồi chỉ đọc thứ
  bước tiếp theo cần. Lịch sử chat không được dùng làm trí nhớ.
- Ghi các hướng đã thử mà hỏng vào `progress.md`, để phiên sau không lặp lại.
- Mỗi quyết định một dòng trong `decisions.md`, có vai và căn cứ.
- Phát hiện khi review ghi vào `Sổ phát hiện` trong `progress.md`, để vòng sau không báo lại.

## Giới hạn
- Vòng sửa–kiểm và vòng review: tối đa 3. Hết 3 vòng, hoặc hai vòng liền không tiến → dừng, báo Owner.
- Đừng lặp lại y nguyên cách vừa hỏng; đổi giả thuyết trước.
- Đọc thì cứ làm. Ghi ra ngoài workspace: theo `.claude/governance/muc-tu-chu.md`.
- Trước khi làm lại một thao tác ghi bị ngắt giữa chừng, đọc lại trạng thái: có thể nó đã xong.

## Review độc lập
Người vẽ không tự review được. Review (bước 5) chạy trong **một cuộc trò chuyện mới**, chỉ đưa vào: mã việc, link khung, tiêu chí,
nguồn cần đối chiếu, và sổ phát hiện các vòng trước. Không đưa kết luận của người vẽ. Không làm được → ghi kết quả là
`không độc lập`.
