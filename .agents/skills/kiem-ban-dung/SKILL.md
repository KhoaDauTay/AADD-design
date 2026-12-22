---
name: kiem-ban-dung
description: Bước 8. So bản dev đã dựng với thiết kế đã chốt - bố cục, component, màu chữ khoảng cách, trạng thái, tương tác, nội dung - ghi sổ lệch có ảnh và mức nặng nhẹ. Dùng khi Owner nói "kiểm bản dựng", "design QA", "so với Figma", hoặc khi dev báo đã xong.
argument-hint: '<VIỆC>'
---

# kiem-ban-dung — kiểm bản dựng so với thiết kế

## Vào → ra
Vào: spec bàn giao, link Figma chính thức, bản dựng (môi trường test do gói dự án ghi, hoặc ảnh chụp/video Owner gửi). Ra: bảng
`Sổ lệch` trong `progress.md`; khi Owner muốn, một bản sạch gửi dev ở `source_output/<VIỆC>/kiem-ban-dung.md`.

## Các bước
1. Lấy ảnh bản dựng: Owner gửi ảnh chụp, hoặc mở bằng trình duyệt nếu gói dự án cho phép và Owner đồng ý (chỉ đọc, không nhập dữ liệu
   thật, không đổi cài đặt). Ghi ngày, môi trường, phiên bản nếu biết.
2. Lấy ảnh khung tương ứng qua connector Figma.
3. So từng màn theo thứ tự: bố cục → component → biến (màu, chữ, khoảng cách) → trạng thái → tương tác → nội dung chữ →
   accessibility. Chỉ ghi điều nhìn thấy được hoặc đo được.
4. Ghi mỗi chỗ lệch một dòng: mã `L<số>`, màn, mô tả, ảnh bản dựng, link khung, mức (`chặn` / `nên sửa` / `nhỏ`), ghi chú.
   `chặn` = sai chức năng, sai tiêu chí, hỏng accessibility. `nhỏ` = lệch vài px không ảnh hưởng.
5. Chỗ có thể là thiết kế sai chứ không phải dev dựng sai (thiết kế không khả thi, thiếu trạng thái) → nhãn `HỎI`, không đổ cho dev.
6. Trình Owner bảng lệch, đề xuất gửi gì cho dev. Agent không tự tạo ticket hay bình luận.

## Xong khi
Owner đồng ý kết quả (hết `chặn`, hoặc Owner chấp nhận phần còn lại). Ghi vào `progress.md` và chuyển `Bước: 9`. Tiếp theo: skill `dong-viec`.
