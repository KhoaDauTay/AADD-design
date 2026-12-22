---
name: thiet-ke
description: Bước 4. Vẽ thiết kế đã được duyệt vào Figma qua connector, trong trang AI của việc, dùng component và biến của design system, đủ trạng thái, và ghi bằng chứng cho từng tiêu chí. Dùng khi Owner nói "vẽ đi", "làm trong Figma", "thiết kế màn <X>" và phương án đã duyệt (hoặc việc nhỏ/lỗi đã đủ điều kiện).
argument-hint: '<VIỆC>'
---

# thiet-ke — vẽ trong Figma

## Vào → ra
Vào: `plan.md` đã duyệt (việc `nhỏ`: `task.md` có `Duyệt`; việc `lỗi`: tiêu chí "đúng ra phải thế nào"). Ra: khung trong trang
`AI · <VIỆC>`, bảng `Bằng chứng` trong `progress.md`.

## Trước khi ghi
1. Kiểm **cổng thiết kế** (danh sách trong `.agents/quy-trinh/day-du.md`). Đỏ → dừng, nói thiếu gì.
2. Có skill Figma của plugin (ví dụ `figma-use`, `figma-generate-design`) → nạp trước lần ghi đầu tiên.
3. Mở file ở dòng `File Figma`. Chưa có trang `AI · <VIỆC>` → tạo, ghi tên trang vào dòng `Trang AI` trong `task.md`. Không có quyền
   sửa file → tạo file nháp mới, ghi link vào `Trang AI`, báo Owner.
4. Nạp thư viện của gói dự án: tìm component và biến sẽ dùng theo danh sách `Thành phần` trong `plan.md` (việc `nhỏ`,
   `lỗi`: theo tiêu chí trong `task.md`).

5. Ước lượng lượt gọi Figma theo mục `Giới hạn` trong `.agents/quy-trinh/day-du.md`; không đủ thì báo Owner trước khi vẽ.

## Vẽ
- Làm từng **lát mỏng**: một màn hình hoặc một trạng thái, xong, ghi bằng chứng, rồi sang cái tiếp. Đừng vẽ hết mọi thứ rồi mới kiểm.
- Thứ tự: luồng chính trạng thái mặc định → các trạng thái khác → nhánh lỗi, huỷ → các breakpoint.
- Dùng instance của component, gán biến cho màu, chữ, khoảng cách. Không detach. Thiếu biến thể → vẽ tạm cạnh đó, đánh dấu
  `ĐỀ XUẤT DS`, ghi vào `decisions.md`.
- Đặt tên khung `<Màn hình> / <Trạng thái>`, auto layout cho mọi thứ co giãn, ghi chú ngắn cạnh khung: tiêu chí nào, trạng thái nào.
- Nội dung chữ thật hoặc gần thật, theo thuật ngữ của sản phẩm.
- Prototype: nối các khung theo `Luồng` trong `plan.md` khi tiêu chí cần thử tương tác.
- Chỉ sửa, xoá khung do chính agent tạo trong trang AI. Khung của người khác → HỎI.

## Bằng chứng
Sau mỗi lát, thêm dòng vào bảng `Bằng chứng` trong `progress.md`: tiêu chí, link khung (có `node-id`), đã kiểm gì, kết quả.
- Kết quả: `đạt` | `hỏng` | `chưa kiểm` | `miễn: Owner, <ngày>` (chỉ khi Owner nói).
- Kiểm tương phản bằng số (tính từ mã màu của biến), ghi tỉ lệ. Kiểm vùng chạm bằng kích thước khung.
- Lấy ảnh chụp khung qua connector để tự nhìn lại trước khi ghi `đạt`: chữ tràn, căn lệch, thiếu trạng thái.
- Sửa lại thì thêm dòng mới; dòng sau cùng được tính.

## Giới hạn
Vòng sửa–kiểm tối đa 3 cho một chỗ. Hết 3 vòng hoặc kẹt vì công cụ (connector lỗi, thiếu quyền) → ghi vào `Đã thử mà hỏng` trong
`progress.md`, báo Owner.

## Xong khi
Mọi tiêu chí có dòng bằng chứng `đạt` (hoặc `miễn`), `progress.md` ghi `Bước: 5` và bước tiếp theo là review trong cuộc trò chuyện mới.
Báo Owner: link trang AI, những gì đã vẽ, các `ĐỀ XUẤT DS` nếu có.

## Thêm cho việc `website`
- Dựng **bộ khối dùng chung** trước (component có biến thể máy tính / máy tính bảng / điện thoại), rồi ghép trang từ khối. Nhiều website
  dùng chung khối thì làm bộ khối một lần cho tất cả.
- Mỗi trang vẽ đủ ba khổ; đặt tên khung `<Trang> / <Khổ>` (ví dụ `Trang chủ / Điện thoại`).
- Thử nội dung dài gấp đôi và ngắn một nửa cho tiêu đề hero và nút.
- Vẽ cả: menu điện thoại mở, form với trạng thái lỗi và thành công, trang 404, ảnh chia sẻ mạng xã hội 1200×630.
- Bằng chứng: mỗi trang × mỗi khổ một dòng.

## Nguyên liệu từ nơi khác
Ảnh, minh hoạ đưa vào thiết kế phải đi qua skill `nhan-tai-nguyen` và có dòng trong sổ nguồn gốc; ghi `node-id` nơi dùng vào sổ.
Việc `ấn phẩm` dùng skill `trien-khai-an-pham` thay cho skill này ở bước 4.
