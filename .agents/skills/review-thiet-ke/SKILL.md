---
name: review-thiet-ke
description: Bước 5. Review độc lập một thiết kế trong Figma - khớp tiêu chí, đúng design system, đủ trạng thái, accessibility, tính dễ dùng, nội dung chữ - phân loại phát hiện SỬA/GIỮ/HỎI, tối đa 3 vòng. Dùng khi Owner nói "review thiết kế <VIỆC>", "soát màn này", hoặc sau bước vẽ. Với tài liệu, báo cáo nghiên cứu, phương án thì dùng review-tai-lieu.
argument-hint: '<VIỆC | link khung Figma>'
---

# review-thiet-ke — review thiết kế

## Độc lập trước tiên
Người vẽ không tự review. Chạy skill này trong **một cuộc trò chuyện mới**. Chỉ đọc: `task.md` (tiêu chí), `plan.md` (luồng, trạng
thái, thành phần), link trang AI, nguồn cần đối chiếu, và `Sổ phát hiện` các vòng trước trong `progress.md`. Không đọc kết luận hay
lời giải thích của người vẽ. Cùng cuộc trò chuyện với lúc vẽ → ghi kết quả là `không độc lập` và báo Owner.

## Vào → ra
Vào: một việc hoặc một link khung. Ra: phát hiện nhóm theo trục, mỗi cái có đề xuất sửa, nhãn `SỬA` / `GIỮ` / `HỎI`, ghi vào
`Sổ phát hiện` trong `progress.md`; `Vòng review` tăng một.

## Các bước
1. Lấy ảnh chụp và cấu trúc từng khung qua connector Figma. Nhìn ảnh, đừng chỉ đọc cấu trúc. Tài khoản có hạn mức
   theo tháng → chụp nhiều khung trong một lệnh; không đủ lượt thì nhờ Owner xuất ảnh khung thả vào chat, ghi rõ phần nào chưa kiểm được.
2. Soát theo các trục dưới đây, từng tiêu chí một.
3. Phân loại **sau khi** kiểm nguồn:
   - `SỬA`: lỗi thật, trong phạm vi việc, có căn cứ (tiêu chí, design system, nguyên tắc, số đo).
   - `GIỮ`: không phải lỗi, ngoài phạm vi, hoặc đi ngược quyết định đã chốt; ghi nguồn.
   - `HỎI`: Owner quyết (khẩu vị, đánh đổi, phạm vi).
4. Ghi phát hiện: mã `R<vòng>-<số>`, trục, link khung, phát hiện, nhãn, xử lý. Nhóm theo trục, lỗi chặn lên đầu.
5. Người vẽ sửa các `SỬA` (quay lại skill `thiet-ke`), rồi vòng tiếp trong cuộc trò chuyện mới.

## Các trục
1. **Khớp tiêu chí**: mỗi tiêu chí thấy được trong khung nào; luồng trong `plan.md` đi hết được, kể cả nhánh lỗi và huỷ.
2. **Đúng design system**: dùng instance, không detach, màu/chữ/khoảng cách gắn biến; không có thứ tự vẽ lại component đã có;
   `ĐỀ XUẤT DS` có lý do.
3. **Đủ trạng thái**: màn hình (tải, rỗng, lỗi, không quyền, dữ liệu dài/ít) và phần tử tương tác (rê, nhấn, focus, vô hiệu).
4. **Accessibility**: tương phản có số đo đạt; vùng chạm đủ; không dùng màu làm tín hiệu duy nhất; thứ tự focus rõ.
5. **Dễ dùng**: soát theo 10 nguyên tắc của Nielsen — trạng thái hệ thống hiển thị, ngôn ngữ của người dùng, quyền kiểm soát và
   hoàn tác, nhất quán, phòng lỗi, nhận ra hơn nhớ lại, linh hoạt, tối giản, giúp sửa lỗi, trợ giúp. Chỉ nêu điều có căn cứ.
6. **Nội dung chữ**: đúng thuật ngữ sản phẩm, nhất quán, thông báo lỗi nói chuyện gì xảy ra và làm gì tiếp; chữ dài không vỡ bố cục.
7. **Sẵn sàng bàn giao**: tên khung và layer có nghĩa, auto layout, ghi chú đủ để dev hiểu mà không cần hỏi lại.

## Trục thêm cho việc `ấn phẩm`
8. **Thương hiệu**: logo đúng phiên bản, đúng khoảng trống; màu đúng; font đúng; logo đối tác đúng file gốc và thứ tự.
9. **Sẵn sàng in**: khổ và lề tràn đúng `nha-in.md`; thông tin trong vùng an toàn; ảnh đủ độ phân giải ở kích thước in; chữ đủ lớn cho
   khoảng cách xem; QR đủ cỡ và quét được.
10. **Nhất quán cả lô**: mọi ấn phẩm cùng key visual, cùng thứ bậc chữ; nội dung chữ khớp nguồn từng ký tự (soát ngày, giờ, địa điểm).
11. **Nguồn gốc nguyên liệu**: mọi ảnh, minh hoạ có dòng `dùng được` trong sổ nguồn gốc; ảnh AI có sự đồng ý của Owner.
Với lô lớn: review theo **mẫu** — soát kỹ mọi ấn phẩm gốc, và ít nhất một ấn phẩm chuyển khổ cho mỗi gốc; soát nội dung chữ thì soát
**tất cả**.
Review xong, cập nhật `trang_thai` từng dòng: hết `SỬA` và mọi `HỎI` đã có câu trả lời → `chờ duyệt`; còn `SỬA` → `cần sửa`; còn chờ
trả lời `HỎI` → giữ `chờ review`.

## Trục thêm cho việc `website`
- Mỗi trang đủ ba khổ; khối dùng lại thật sự là component; menu điện thoại, form, 404 có đủ; hành động chính thấy ngay ở màn hình đầu.

## Góc nhìn thứ hai (tuỳ chọn)
`source_input/skill-library/` có skill phản biện hoặc soát theo nguyên tắc (ví dụ soát theo heuristic, soát lệch design system) → có thể
chạy thêm như một góc nhìn thứ hai. Phát hiện của nó được ghi và phân loại như mọi phát hiện khác, không tự động là `SỬA`.

## Đề xuất cách sửa, không chỉ nêu lỗi
Ưu tiên cách bớt thứ: gộp hai trạng thái gần giống, dùng component có sẵn thay bản gần giống, bỏ một bước thừa trong luồng, cắt phạm
vi. Ý kiến thẩm mỹ không có căn cứ → `HỎI`, không phải `SỬA`.

## Luật vòng
Tối đa 3 vòng. Từ vòng 2 chỉ soát phần đã đổi và các `SỬA` cũ. Không báo lại `GIỮ`/`HỎI` đã ghi; báo lại `SỬA` chỉ khi cách sửa sai.
Cần thêm vòng → chỉ khi Owner cho phép: dòng `Vòng thêm: Owner, <ngày>` trong `progress.md`.

## Xong khi
Không còn lỗi chặn, mọi `HỎI` đã đưa Owner kèm các lựa chọn và cái giá của mỗi cái, **cổng trình** được kiểm. Cổng xanh cho cả việc → ghi `Bước: 6` vào `progress.md`.
