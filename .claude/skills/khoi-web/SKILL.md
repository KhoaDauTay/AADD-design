---
name: khoi-web
description: Gõ một câu ra một khối web (đầu trang, mở đầu, sản phẩm, bảng giá, khách nói gì, hỏi đáp, liên hệ, chân trang) hoặc một trang ngắn, đủ khổ máy tính và điện thoại - phác bản xem tạm trước, designer chọn rồi mới dựng trong Figma thành lớp sửa được. Dùng khi designer nói "cần cục hero cho web…", "thiết kế khối bảng giá", "làm landing page trong Figma", "vẽ thẳng vào Figma".
argument-hint: '<loại khối> cho <ai, ngành gì> [link file Figma]'
---

# khoi-web — một câu ra một khối web

## 1. Đủ thì làm luôn
Cần ba điều: **loại khối**, **cho ai / ngành gì**, **khách phải làm gì tiếp** (đặt bàn, mua, để lại số). Thiếu điều nào thì đoán và nói ra
trong một dòng. Chỉ hỏi khi không đoán nổi ngành.

Khi vào Figma, đặt ở đâu, theo thứ tự: link designer đưa → `File làm việc` trong `projects/<tên>/figma.md` (trang `AI · <VIỆC>`) → tạo file nháp mới trong
Drafts. Đang có thư viện của team thì dùng component và biến của thư viện.

## 2. Phần phải có
| Khối | Phải có |
|---|---|
| Đầu trang | logo, 3–5 đường dẫn, một nút chính; điện thoại: nút menu |
| Mở đầu | một câu chính, một câu phụ, một nút chính, một hình lớn. Có đặt bàn, đăng ký: mặc định chỉ một nút; đặt ô chọn ngay trong khối thì vẽ cả lỗi và gửi xong |
| Sản phẩm, thực đơn | tiêu đề, 3–6 thẻ cùng cỡ: hình, tên, mô tả một dòng, giá |
| Bảng giá | 2–3 gói, gói nên chọn nổi hơn, giá (chưa có thì `[CẦN NỘI DUNG]`), quyền lợi, nút từng gói |
| Khách nói gì | 2–3 ô `[LỜI KHÁCH]`, `[TÊN, VAI TRÒ]`; không viết lời khen giả |
| Hỏi đáp | 4–6 câu khách thật sự hay hỏi, một câu mở sẵn, lối liên hệ |
| Liên hệ, đăng ký | ít ô nhất có thể, có nhãn; vẽ cả trạng thái lỗi và gửi xong |
| Chân trang | logo, nhóm đường dẫn, địa chỉ, giờ mở cửa, liên hệ, bản quyền |

Web sắp lên sóng mà chưa có lời khách hay giá thật: đề xuất **ẩn khối đó**, soạn sẵn tin nhắn xin lời khách kèm xin phép đăng. Không để ô trống lên trang
thật.

## 3. Chọn hướng trước khi vẽ
Ghi vào `viec.md` ba dòng: màu (lấy từ chính ngành đó), phông (có đủ dấu tiếng Việt, ví dụ Be Vietnam Pro), và **một điểm nhấn** khiến khối
này không thể đem dùng cho ngành khác. Tránh lối mòn: nền chuyển tím xanh, ba thẻ icon giống hệt nhau, câu "Nâng tầm trải nghiệm".

## 4. Vẽ
**Bản đầu và mọi lần sửa: bản xem tạm ngoài Figma** theo `lam-nhanh` mục 5, vẫn theo các điểm 3, 5, 6 dưới đây. Designer chọn, bảo "đưa vào Figma" hay "vẽ thẳng vào Figma" thì làm đủ:
1. Nạp skill Figma chính thức nếu có (`figma-use`, `figma-generate-design`) trước lần ghi đầu tiên.
2. **Tiết kiệm lượt gọi**: tài khoản gói Starter hoặc ghế chỉ xem có 20 lượt mỗi tháng. Dựng cả hai khổ trong **một** lệnh, và lấy ảnh chụp
   ngay trong lệnh đó. Không đọc lại cả file để kiểm.
3. Khung máy tính rộng 1440, khung điện thoại rộng 390, đặt cạnh nhau. Tên khung: `<Khối> / Máy tính`, `<Khối> / Điện thoại`.
4. Chữ là chữ thật, hình là lớp riêng, dùng auto layout cho nhóm co giãn. Tên lớp tiếng Việt có nghĩa.
5. Điện thoại xếp lại theo chiều dọc, không thu nhỏ bản máy tính. Chữ thường từ 16, nút cao từ 44.
6. **Phần hình làm theo skill `hinh-va-icon`**: ảnh chung một bối cảnh, icon chung một hệ nét, có lớp trước lớp sau. Đừng thay ảnh bằng hình khối
   đơn giản rồi coi là xong. Designer chưa đồng ý ảnh AI: để khung màu đặc, tên lớp ghi mô tả ảnh cần, và báo là còn thiếu ảnh.

## 5. Tự soát trên ảnh chụp
Chữ có bị cắt, đè, hay xuống dòng xấu không; dấu tiếng Việt đủ không; chữ thường tương phản từ 4,5:1; nhìn hai giây có biết phải bấm gì
không; còn `[CẦN NỘI DUNG]` nào. Sai thì sửa trong một lệnh nữa rồi mới báo.

## 6. Báo
Hình (đã vào Figma thì link tới đúng khung), một dòng đã tự chọn gì, danh sách nội dung còn thiếu, một câu hỏi. Cập nhật `viec.md`.

## Khi không ghi được vào Figma
- Hết lượt gọi: nói rõ, đề xuất chờ sang tháng, dùng tài khoản có ghế Full, và vẫn đưa bản xem tạm.
- Chưa kết nối: vẽ **bản xem tạm** theo mục 5 của `lam-nhanh` ngay trong lượt này, kèm một câu cách nối theo `ket-noi`.
- Lỗi giữa chừng: mở file xem đã có khung chưa rồi mới chạy lại, để không ra hai bản.
