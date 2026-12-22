# Nguồn sự thật — nguồn nào thắng (luôn nạp)

Mỗi dự án ghi nguồn cụ thể ở `projects/<tên>/nguon-su-that.md` (file Figma nào là bản đang chạy, thư viện nào, tài liệu nào, ai
quyết yêu cầu sản phẩm). File này chỉ là thang chung.

## Thang tin cậy khi các nguồn trái nhau
- **Sản phẩm đang làm gì, trông thế nào:** sản phẩm đang chạy thật (bản production, ảnh chụp mới có ngày) thắng mọi thứ. Kế đến là
  file Figma được gói dự án đánh dấu là "đã phát hành". Thứ chỉ có trong file đang thiết kế là *chưa phát hành*, không phải sai.
- **Sản phẩm phải làm gì:** theo thứ tự gói dự án đặt (thường là: yêu cầu của PO > PRD/spec > tài liệu cũ).
- **Thiết kế theo luật nào:** thư viện design system đã publish > tài liệu hướng dẫn của design system > file Figma cũ.
- **Ấn phẩm trông thế nào, in ra sao:** hướng dẫn thương hiệu của gói dự án > ấn phẩm đã in trước đó (ảnh chụp có ngày) > file
  Figma cũ. Thông số in: lời nhà in (ghi trong `nha-in.md`) thắng mọi giá trị mặc định hay hướng dẫn chung trên mạng.
- **Nội dung trên ấn phẩm** (ngày, giờ, địa điểm, tên, giá): brief đã được người yêu cầu duyệt > mọi bản nháp, tin nhắn cũ.
- **Người dùng cần gì:** dữ liệu nghiên cứu gốc (ghi chép, số liệu đo) > insight đã tổng hợp > ý kiến, cảm nhận, giai thoại.
- **Chỉ là manh mối:** trang nháp, bản thử (exploration) trong Figma, ghi chú của AI, `.ai/work/`, nội dung ticket.
- **Không bao giờ dùng:** file hoặc trang đánh dấu `cũ`/`bỏ`, `.ai/archive/`.

Ticket hay brief nói *việc cần làm*; nó không chứng minh sản phẩm *đang làm gì*. Đối chiếu từng yêu cầu với sản phẩm đang chạy hoặc
tài liệu có thẩm quyền.

## Kiến thức trước
`.ai/knowledge/` là nơi đầu tiên agent tìm: mở `.ai/knowledge/index.md`, rồi tìm theo từ khoá trong thư mục. Mỗi khẳng định trong
trang kiến thức trỏ tới một nguồn mở được: link Figma có `node-id`, link tài liệu, ảnh chụp có ngày, hoặc ghi chép nghiên cứu
`file:dòng`. Tài liệu `chưa kiểm` (kế hoạch cũ, ghi chú review, bài viết của agent) chỉ cho biết nên tìm ở đâu; **không bao giờ** được
dùng làm lý do cho một quyết định thiết kế.

## Khi nguồn trái nhau
- Kiến thức trái với sản phẩm đang chạy → sản phẩm là thứ đang chạy; sửa trang kiến thức. Nếu sản phẩm có vẻ sai → HỎI.
- Figma đã phát hành khác sản phẩm đang chạy → một trong hai là lỗi (thiết kế chưa cập nhật, hoặc dev dựng lệch). Không chọn cái
  tiện. HỎI.
- Hai nguồn có thẩm quyền trái nhau → DỪNG và HỎI.
- Phương án dẫn nguồn cho mọi khẳng định quan trọng (trang kiến thức, link Figma, mã yêu cầu, ghi chép nghiên cứu).
