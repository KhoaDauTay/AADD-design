---
name: brief-an-pham
description: Bước 1 của việc ấn phẩm. Nhận yêu cầu làm ấn phẩm in hoặc sự kiện (poster, standee, backdrop, banner, brochure, tờ rơi, thẻ tên, thư mời…), viết creative brief và lập danh sách từng ấn phẩm với khổ, số lượng, chất liệu, nội dung, hạn. Dùng khi Owner nói "làm ấn phẩm cho sự kiện", "cần 30 creative", "brief in ấn", "lên danh sách ấn phẩm".
argument-hint: '<MÃ VIỆC hoặc mô tả sự kiện/chiến dịch>'
---

# brief-an-pham — creative brief và danh sách ấn phẩm

Một lô ấn phẩm cùng chiến dịch là **một việc**. Brief trả lời "vì sao, cho ai, nói gì"; danh sách trả lời "làm những cái gì, khổ nào,
bao nhiêu, hạn nào". Thiếu một trong hai thì chưa dựng bản thật; phác hướng để bàn thì được, ghi "phác".

## Vào → ra
Vào: brief, email, tin nhắn hay ticket của người yêu cầu. Ra: `.ai/work/<VIỆC>/task.md` (Loại `ấn phẩm`) và
`.ai/work/<VIỆC>/danh-sach.csv`.

## Các bước
1. Tạo thư mục việc từ `.ai/work/_template/` (cả `danh-sach.csv`). Lưu nguyên văn yêu cầu vào `.ai/intake/<VIỆC>/<VIỆC>@<ngày>.md`.
2. Điền phần **creative brief** trong `task.md`:
   - Mục tiêu: sau khi thấy ấn phẩm, người xem làm gì (đăng ký, đến gian hàng, nhớ thương hiệu…).
   - Khán giả: ai, xem ở đâu, xem bao lâu (lướt qua 3 giây ở hành lang khác đọc kỹ tờ brochure).
   - Thông điệp chính: **một** câu. Thông điệp phụ: tối đa ba.
   - Thứ bậc thông tin: cái gì to nhất, cái gì thứ hai, cái gì nhỏ nhất.
   - Bắt buộc phải có: logo, logo đối tác/nhà tài trợ, QR, hashtag, ngày giờ, địa điểm, dòng pháp lý.
   - Cấm hoặc tránh: màu, hình, câu chữ không được dùng.
   - Giọng điệu, cảm xúc mong muốn; ví dụ tham khảo (link, ảnh) và **điều không muốn giống**.
   - `Người yêu cầu`, người duyệt cuối, `Hạn` (ngày cần ấn phẩm có mặt ở sự kiện).
3. Lập `danh-sach.csv`: mỗi ấn phẩm một dòng, theo cột của mẫu. Cùng một thiết kế in nhiều khổ → mỗi khổ một dòng. Khổ ghi bằng mm
   (rộng x cao, khổ thành phẩm, chưa cộng lề tràn).
4. Đối chiếu: nội dung chữ (ngày, giờ, địa điểm, tên, giá) lấy nguyên văn từ nguồn người yêu cầu đã xác nhận; mỗi dòng ghi nguồn vào cột
   `nguon_noi_dung`. Thiếu hay mâu thuẫn → `Câu hỏi mở`.
5. **Tính ngược hạn**: hạn có mặt ở sự kiện − vận chuyển − thời gian in (từ `projects/<tên>/nha-in.md`, chưa có thì hỏi) − in thử và
   sửa − duyệt = **hạn chốt file**. Ghi cả hai hạn vào `task.md`. Hạn chốt file đã qua hoặc quá sát → báo Owner ngay, kèm đề xuất cắt
   bớt ấn phẩm hoặc đổi nhà in.
6. Ước lượng công: ấn phẩm "gốc" (thiết kế mới) tốn nhiều hơn ấn phẩm "chuyển khổ" (dựng lại từ gốc). Đánh dấu ở cột `loai`. Báo
   Owner tổng số gốc và chuyển khổ, để Owner thấy 30 ấn phẩm thật ra là bao nhiêu thiết kế.
7. Tiêu chí nghiệm thu chung cho cả lô (ví dụ: "mọi ấn phẩm có logo đúng vị trí, QR quét được, chữ đọc được ở khoảng cách xem").
   Hỏi Owner tối đa **ba câu** mỗi lượt, theo thứ tự: chữ phải in (tính là một câu, xin dán nguyên văn một lần, không đề xuất vì cấm bịa) → ngày cần có hàng → đã có
   nhà in chưa. Thứ khác để ở `Câu hỏi mở`, hỏi lượt sau. Hạn nói mơ hồ ("tuần sau"): nêu một ngày cụ thể rồi xin xác nhận.
8. Chưa có thông số nhà in thì soạn sẵn tin nhắn ngắn để Owner gửi họ (tối đa bốn câu hỏi: kịp ngày không, file kiểu gì, lề tràn và màu, giá).
   Điều Owner chưa xác nhận trong tin nhắn phải để trong ngoặc vuông, như `[ngày cần hàng, đề xuất 30/12]`, và nói một dòng mình đã tự đoán gì (giấy, số mặt), và vẫn phác hướng được với giá trị mặc định (luật thiết kế), ghi "chờ xác nhận".
   Chưa có gói dự án thì ghi tạm thông số vào `task.md`.

## Không bao giờ
- Tự bịa nội dung chữ (ngày giờ, giá, tên diễn giả); để trống và hỏi.
- Ghi tên, số điện thoại cá nhân của khách mời vào file trừ khi đó là nội dung phải in và người yêu cầu đã gửi.

## Xong khi
Brief đủ mục, mọi dòng `danh-sach.csv` có khổ, số lượng, chất liệu, nguồn nội dung; hạn chốt file đã tính (chưa có thời gian in thì ghi
`tạm tính`). Tiếp theo là bước 2, `nap-kien-thuc`: nạp thương hiệu và thông số nhà in, rồi mới kiểm **cổng phương án**. Ghi `Bước: 2` vào `progress.md`.
