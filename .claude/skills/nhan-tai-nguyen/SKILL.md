---
name: nhan-tai-nguyen
description: Đưa ảnh, minh hoạ, logo, video hay nội dung từ nơi khác (Gemini, ChatGPT, Midjourney, Firefly, Canva, Google Drive, Dropbox, ảnh chụp, kho ảnh, file khách gửi) vào workspace làm nguyên liệu, kiểm quyền dùng và chất lượng, ghi sổ nguồn gốc, rồi lắp vào Figma. Cũng viết sẵn câu lệnh tạo ảnh để chạy ở công cụ khác. Dùng khi Owner nói "lấy ảnh từ Gemini", "dùng ảnh này", "thêm ảnh vào thiết kế", "viết prompt tạo ảnh", "lấy file từ Drive".
argument-hint: '<MÃ VIỆC> [đường dẫn file hoặc mô tả nguyên liệu]'
---

# nhan-tai-nguyen — nguyên liệu từ nhiều nguồn

Mỗi công cụ giỏi một việc: Gemini hay ChatGPT tạo ảnh, Canva có sẵn mẫu, Drive giữ ảnh chụp sự kiện, Figma là nơi lắp ráp. Skill này là
**cửa nhận chung**: thứ gì từ ngoài vào cũng đi qua cùng một chỗ, được kiểm và ghi nguồn gốc, rồi mới được đặt vào thiết kế.

## Nơi để
- **Hộp nhận**: `source_input/tai-nguyen/hop-nhan/` — designer thả file vào đây (kéo thả, tải về, lưu từ app khác). Agent không xoá gì
  ở đây.
- **Đã nhận**: `source_input/tai-nguyen/<VIỆC>/` — file đã kiểm, đã đổi tên.
- **Sổ nguồn gốc**: `source_input/tai-nguyen/so-nguon-goc.csv` — mỗi file một dòng. Không có dòng trong sổ thì không được dùng.
  Ảnh designer tự thêm vào file Figma rồi bảo dùng: dùng luôn, ghi một dòng, nhắc một câu kiểm giấy phép trước khi đăng hay in.

## A. Nhận một file
1. Tìm file trong hộp nhận (hoặc đường dẫn Owner đưa, hoặc qua connector: Google Drive, Dropbox, Canva… nếu môi trường có).
2. Hỏi hoặc suy từ ngữ cảnh: nguồn (công cụ nào, ai gửi), câu lệnh đã dùng nếu là ảnh AI, ai sở hữu, được dùng ở đâu.
3. Kiểm:
   - **Quyền dùng**: ảnh mua (giấy phép nào), ảnh tự chụp, ảnh khách gửi (có ghi được phép dùng không), ảnh AI (Owner đã đồng ý dùng ảnh
     AI cho việc này chưa — luật nguyên tắc). Không rõ → trạng thái `chờ xác nhận quyền`, không đưa vào thiết kế.
   - **Người trong ảnh**: ảnh có mặt người thật nhận ra được → cần có sự đồng ý; ảnh AI không được giả làm người thật hay nhân viên thật.
   - **Chất lượng**: kích thước px; với ấn phẩm in, tính kích thước in tối đa ở 300 dpi (px ÷ 300 × 25,4 = mm). Ảnh tạo bằng AI hay ảnh
     tải từ chat thường nhỏ hơn mức cần cho khổ lớn — báo ngay, đề xuất: tạo lại ở độ phân giải cao hơn, phóng to bằng công cụ chuyên
     dụng (Owner duyệt), hay đổi bố cục để ảnh nhỏ hơn.
   - **Thương hiệu**: ảnh AI hay mẫu Canva có chèn logo, chữ, hình nhận diện của bên khác → không dùng.
4. Đổi tên (hình đã có đuôi người vẽ như `nen_gemini_v1.png` thì giữ nguyên): `<VIỆC>_<loai>_<mo-ta-ngan>_<nguon>_v<số>.<đuôi>` (không dấu, không khoảng trắng), chuyển sang `source_input/tai-nguyen/<VIỆC>/`
   (chép, không xoá bản trong hộp nhận; báo Owner có thể dọn hộp nhận).
5. Ghi một dòng vào `so-nguon-goc.csv`. Sổ chưa có (bản sao mới của workspace) → tạo với dòng tiêu đề:
   `ten_file,viec,loai,nguon,cau_lenh_hoac_nguoi_gui,quyen_dung,anh_ai,co_nguoi_that,kich_thuoc_px,kho_in_toi_da_mm_300dpi,trang_thai,dung_o,ngay_nhan,ghi_chu`.

## B. Lắp vào Figma
- Môi trường có công cụ đưa ảnh lên Figma (ví dụ connector Figma có chức năng tải tài nguyên lên file): đặt ảnh vào đúng khung trong
  trang `AI · <VIỆC>`, đặt tên lớp theo tên file, ghi `node-id` vào cột `dung_o` của sổ.
- Không có: hướng dẫn Owner kéo file từ thư mục `source_input/tai-nguyen/<VIỆC>/` vào đúng khung (nêu tên khung), rồi ghi lại.
- Ảnh trong thiết kế phải truy được về một dòng trong sổ; review sẽ kiểm điều này.

## C. Viết câu lệnh tạo ảnh để chạy ở nơi khác
Tạo thẳng trong Figma, hoặc cần cả bộ ảnh và icon ăn khớp nhau: dùng `hinh-va-icon`. Vẽ bằng Gemini hay AI Studio: dùng `ve-bang-gemini` (ở đó chỉ viết một câu lệnh).

Khi Owner muốn tạo ảnh bằng Gemini, ChatGPT, Firefly, Midjourney hay tính năng tạo ảnh của Figma:
1. Viết câu lệnh bám key visual đã duyệt và `thuong-hieu.md`: chủ thể, bố cục, góc máy, ánh sáng, bảng màu (tên màu, không chỉ mã HEX),
   phong cách; **tỉ lệ khung và độ phân giải cần** theo khổ in; phần để trống cho chữ; điều cấm (không chữ, không logo, không người thật
   nhận ra được, không bắt chước phong cách của một nghệ sĩ hay thương hiệu cụ thể).
2. (Không áp dụng cho Gemini, AI Studio.) Viết 2–3 biến thể câu lệnh khác nhau ở một yếu tố (góc máy, ánh sáng) để Owner chọn.
3. Lưu vào `source_output/<VIỆC>/cau-lenh-tao-anh.md`, mỗi câu lệnh một mã (`P1`, `P2`…). Trong lời đáp
   đưa luôn câu lệnh để chép. Owner chạy ở công cụ ngoài rồi **thả ảnh vào chat** kèm mã câu lệnh (nhiều file thì bỏ vào hộp nhận); quay lại phần A.
   Kèm một câu nhắc: đây là ảnh AI, ghi rõ khi dùng, xem điều khoản dùng thương mại của công cụ đó, và đừng thay ảnh sản phẩm thật trên trang bán.
4. Công cụ tạo ảnh có sẵn trong môi trường (ví dụ tạo ảnh của Figma): chỉ chạy khi Owner đồng ý, và báo nếu nó tốn lượt hay tín dụng.

## Không bao giờ
- Tải ảnh từ web bất kỳ (kết quả tìm kiếm, mạng xã hội, site đối thủ) để dùng trong thiết kế.
- Gửi ảnh chưa công bố, ảnh sản phẩm hay ảnh có người thật lên công cụ AI bên ngoài khi Owner chưa cho phép.
- Xoá hay ghi đè file trong hộp nhận và trong sổ nguồn gốc.

## Xong khi
File đã nằm trong `source_input/tai-nguyen/<VIỆC>/`, có dòng trong sổ với trạng thái `dùng được`, và (nếu đã lắp) có `node-id`.
