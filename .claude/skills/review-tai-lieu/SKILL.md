---
name: review-tai-lieu
description: Review chất lượng một sản phẩm không phải khung Figma - phương án, brief, báo cáo nghiên cứu, spec bàn giao, đề xuất design system, luật và skill của workspace. Đối chiếu nguồn, tìm rủi ro và cách đơn giản hơn, phân loại SỬA/GIỮ/HỎI, tối đa 3 vòng. Dùng khi Owner nói "review cái này", "hướng này ổn không", "soát báo cáo", hoặc trước khi trình phương án.
argument-hint: '<file, thư mục, mã việc hoặc mô tả thứ cần review>'
---

# review-tai-lieu — review tài liệu và phương án

## Vào → ra
Vào: một sản phẩm, mục đích và người đọc của nó. Ra: phát hiện nhóm theo trục, mỗi cái có đề xuất, nhãn `SỬA` / `GIỮ` / `HỎI`; ghi vào
`Sổ phát hiện` trong `progress.md` khi có việc, mã `Q<vòng>-<số>`.

## Các bước
1. **Đóng khung**: nó để làm gì, ai đọc, quyết định nào đang chờ nó. Nguồn đối chiếu: `.claude/rules/01-nguon-su-that.md`. Không rõ mục
   đích → hỏi Owner trước khi review.
2. **Độc lập**: không review sản phẩm do chính cuộc trò chuyện này viết. Mở cuộc trò chuyện mới, chỉ đưa sản phẩm, mục đích, người đọc,
   nguồn và sổ phát hiện cũ. Không làm được → ghi `không độc lập`.
3. **Phân loại** sau khi kiểm nguồn: `SỬA` (lỗi thật trong phạm vi), `GIỮ` (không phải lỗi, ngoài phạm vi, ngược quyết định đã chốt; ghi
   nguồn), `HỎI` (Owner quyết).
4. Sửa các `SỬA`, rồi vòng tiếp. Hết 3 vòng mà còn lỗi chặn → dừng, báo Owner.

## Các trục
1. **Đúng mục đích**: giải đúng vấn đề; phạm vi không quá rộng, không quá hẹp; tiêu chí xong kiểm được.
2. **Khớp nguồn**: mọi khẳng định quan trọng có nguồn mở được; không trái quyết định đã chốt, spec, design system. Hai nguồn trái nhau →
   `HỎI`, không chọn.
3. **Bằng chứng người dùng** (báo cáo nghiên cứu): mỗi insight dẫn về ghi chép gốc với mã người tham gia; số người nói điều đó được
   ghi rõ; không suy rộng từ một hai người thành "người dùng muốn…"; câu trích là nguyên văn, có thật; không lộ thông tin cá nhân.
4. **Đơn giản**: có làm **giảm** số khái niệm người đọc phải nhớ không; có phần, nhánh hay bước nào bỏ hẳn được không.
5. **Rủi ro và đảo ngược được**: điều gì vỡ nếu sai; ảnh hưởng tới dev đã dựng; điều cần Owner hoặc người giữ thư viện duyệt.
6. **Kiểm được**: mỗi tiêu chí có cách kiểm (nhìn khung nào, đo gì, thử với ai).
7. **Người đọc**: người nhận dùng được mà không phải hỏi lại; không có tham chiếu trống hay mã nội bộ vô nghĩa với họ.

## Đề xuất cách sửa, không chỉ nêu lỗi
Ưu tiên cách bớt thứ: gộp phần trùng, cắt phạm vi, thay đoạn dài bằng một bảng hay một hình, dùng chuẩn có sẵn thay bản gần giống.

## Luật vòng
Tối đa 3 vòng; từ vòng 2 chỉ soát phần đã đổi; không báo lại `GIỮ`/`HỎI` đã ghi; báo lại `SỬA` chỉ khi cách sửa sai.

## Xong khi
Không còn lỗi chặn. Mọi `HỎI` đã đưa Owner kèm các lựa chọn và cái giá của mỗi cái.
