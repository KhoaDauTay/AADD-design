---
name: ban-giao
description: Bước 7. Viết spec bàn giao cho dev từ thiết kế đã chốt - danh sách màn hình và trạng thái, luồng, component và biến dùng, hành vi tương tác, trường hợp biên, nội dung chữ, accessibility, đề xuất design system - vào source_output/<VIỆC>/, sạch ngữ cảnh AI. Dùng khi Owner nói "bàn giao", "viết spec cho dev", "handoff".
argument-hint: '<VIỆC>'
---

# ban-giao — bàn giao cho dev

## Vào → ra
Vào: việc có `Chốt thiết kế: Owner, <ngày>`, khung đã nằm ở trang chính thức. Ra: `source_output/<VIỆC>/ban-giao.md` (và ảnh kèm
nếu cần), người đọc là dev và QA.

## Các bước
1. Kiểm **cổng bàn giao** (danh sách trong `.agents/quy-trinh/day-du.md`). Khung còn ở trang AI → nhắc Owner chuyển, chờ link mới.
2. Lấy cấu trúc, biến và ảnh chụp từng khung qua connector Figma, từ **link chính thức** (không phải trang AI).
3. Viết `ban-giao.md` với đủ các mục bắt buộc dưới đây. Mục không áp dụng → ghi `không áp dụng: <lý do>`.
4. Dò lại: mọi tiêu chí trong `task.md` thấy được ở mục nào của spec.
5. Soát sạch ngữ cảnh AI: không đường dẫn workspace, không tên skill, không mã phát hiện review, không ghi chú của agent.
6. Đề xuất Owner: gửi link spec cho ai, ở đâu (tracker, chat). Agent không tự gửi.

## Mục bắt buộc của `ban-giao.md`
1. **Tóm tắt**: việc gì, cho ai, vì sao; link ticket; link trang Figma chính thức.
2. **Luồng**: các bước, nhánh lỗi, nhánh huỷ; link prototype nếu có.
3. **Màn hình và trạng thái**: bảng — màn hình, trạng thái, link khung (`node-id`), ghi chú hành vi.
4. **Thành phần**: component (tên đúng như trong thư viện, variant, thuộc tính) và biến (màu, chữ, khoảng cách) dùng ở từng màn.
   Ghi rõ phần nào là mới, chưa có trong thư viện.
5. **Tương tác**: điều kiện bật/tắt nút, xác thực dữ liệu nhập, thông báo, chuyển cảnh, thời gian chờ, hành vi khi mất mạng.
6. **Trường hợp biên**: dữ liệu rỗng, rất dài, rất nhiều, ký tự đặc biệt, quyền khác nhau, ngôn ngữ khác nhau.
7. **Nội dung chữ**: bảng — vị trí, nội dung, ghi chú (biến, số nhiều/số ít).
8. **Accessibility**: thứ tự focus, nhãn cho trình đọc màn hình, các chỗ đã đo tương phản.
9. **Thay đổi so với bản đang chạy**: phần nào đổi, phần nào giữ, để dev ước lượng.
10. **Câu hỏi còn mở** cho dev hoặc PO, nếu có.

## Không bao giờ
- Bịa giá trị (mã màu, khoảng cách) không lấy từ Figma.
- Gửi spec ra ngoài khi Owner chưa đồng ý.

## Xong khi
Đủ mười mục, mọi tiêu chí truy được tới spec, Owner đã đọc. Ghi link spec vào `progress.md`, `Bước: 8` (hoặc 9 nếu bỏ qua kiểm bản
dựng).

## Thêm cho việc `website`
Ngoài mười mục bắt buộc, spec website có:
- Sơ đồ trang và danh mục trang (đường dẫn, mục đích), lấy từ `plan.md`.
- Danh mục khối: mỗi khối, các biến thể theo khổ, trang nào dùng, nội dung nào là cố định và nội dung nào cần sửa được (để dev làm phần
  quản trị nội dung nếu có).
- Hành vi theo khổ: điểm chuyển khổ, khối nào xếp lại, ẩn hay thu gọn trên điện thoại.
- Với mỗi trang: tiêu đề và mô tả cho công cụ tìm kiếm, ảnh chia sẻ mạng xã hội, form gửi đi đâu (hỏi người yêu cầu).
- Tài nguyên xuất: ảnh (định dạng, kích thước 1x/2x), icon SVG, font và giấy phép web; nguồn gốc ảnh lấy từ sổ nguồn gốc.

Việc `ấn phẩm` không dùng skill này; dùng `xuat-file-in`.
