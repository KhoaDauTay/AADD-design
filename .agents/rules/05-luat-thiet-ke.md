# Luật nghề thiết kế

## Design system
- Dùng component, variant và biến (màu, chữ, khoảng cách, bo góc, đổ bóng) của thư viện đã publish. Không tô màu hay đặt cỡ chữ bằng
  giá trị rời khi thư viện có biến tương ứng.
- Không detach component để sửa nhanh. Cần biến thể chưa có → ghi đề xuất cho người giữ thư viện trong `decisions.md`, vẽ tạm ở trang
  AI và đánh dấu `ĐỀ XUẤT DS`.
- Thư viện chưa có thứ cần dùng: tìm trong thư viện trước (tìm theo tên và theo chức năng), rồi trong sản phẩm đang chạy, rồi mới vẽ
  mới. Ghi đã tìm ở đâu vào `plan.md` mục `Đã có sẵn`.

## Màn hình và trạng thái
- Mỗi màn hình có đủ trạng thái áp dụng được: mặc định, đang tải, rỗng, lỗi, không có quyền, dữ liệu dài/nhiều, dữ liệu ít, ngoại
  tuyến. Trạng thái không áp dụng → ghi lý do trong `plan.md`, đừng lặng lẽ bỏ.
- Mỗi phần tử tương tác có đủ trạng thái: mặc định, rê chuột, nhấn, focus bàn phím, vô hiệu, đang xử lý.
- Dùng nội dung thật hoặc gần thật (tên dài, số lớn, ngôn ngữ của sản phẩm). Không dùng lorem ipsum ở bản trình duyệt.
- Kích thước khung theo các breakpoint gói dự án quy định.

## Khả năng tiếp cận (accessibility)
- Độ tương phản chữ thường ≥ 4.5:1, chữ lớn và biểu tượng có nghĩa ≥ 3:1 (WCAG 2.2 AA). Ghi số đo vào bằng chứng, đừng ước bằng mắt.
- Vùng chạm ≥ 24×24 px (web) và theo chuẩn nền tảng cho mobile (44 pt iOS, 48 dp Android).
- Không dùng màu làm cách duy nhất để truyền nghĩa; luôn kèm chữ hoặc biểu tượng.
- Ghi thứ tự focus và nhãn cho trình đọc màn hình ở những chỗ không hiển nhiên.

## File Figma
- Đặt tên layer và khung có nghĩa (`Danh sách thiết bị / Rỗng`), không để `Frame 123`.
- Dùng auto layout cho mọi thứ co giãn được.
- Mỗi khung trình duyệt có ghi chú ngắn: thuộc việc nào, trạng thái nào, tiêu chí nào.

## Nội dung chữ
- Theo giọng văn và thuật ngữ của sản phẩm (gói dự án). Nhất quán một từ cho một khái niệm.
- Thông báo lỗi nói chuyện gì xảy ra và người dùng làm gì tiếp.

## Quyết định và review
- Hỏi trước khi đổi một quyết định Owner đã chốt (luồng, phạm vi, thuật ngữ, pattern). Nêu quyết định, mối lo, đánh đổi, các lựa chọn,
  rồi chờ.
- Một quyết định đã kiểm bằng nguồn hay bằng dữ liệu người dùng chỉ bị đảo khi có bằng chứng mới. Bác một góp ý review: nêu nguồn.
- Ý kiến thẩm mỹ không có căn cứ (nguồn, nguyên tắc, dữ liệu) là `GIỮ` hoặc `HỎI`, không phải `SỬA`.
