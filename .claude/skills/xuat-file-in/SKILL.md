---
name: xuat-file-in
description: Bước 7–8 của việc ấn phẩm. Kiểm từng ấn phẩm trước khi in (preflight), xuất file in theo đúng cách nhà in yêu cầu, đặt tên file, viết phiếu gửi nhà in, rồi kiểm bản in thử. Dùng khi Owner nói "xuất file in", "chuẩn bị gửi nhà in", "preflight", "kiểm bản in thử", "proof".
argument-hint: '<MÃ VIỆC> [mã ấn phẩm…]'
---

# xuat-file-in — từ Figma tới nhà in

File in sai là tiền và thời gian không lấy lại được. Agent chuẩn bị và kiểm; **Owner tự gửi nhà in và tự duyệt bản in thử**.

## Vào → ra
Vào: các dòng `đã duyệt` trong `danh-sach.csv`, `projects/<tên>/nha-in.md`. Ra: file in và `phieu-gui-nha-in.md` trong
`source_output/<VIỆC>/`, cột `file_in` và `trang_thai = đã xuất`; sau in thử: kết quả trong `progress.md`.

## 1. Phiếu kiểm trước khi in (mỗi ấn phẩm)
Đánh dấu từng mục; một mục hỏng là ấn phẩm đó chưa được xuất.
- [ ] Khổ khung = khổ thành phẩm + lề tràn đúng `nha-in.md`; nền và ảnh tràn hết lề tràn.
- [ ] Chữ, logo, QR nằm trong vùng an toàn; không có gì quan trọng sát mép cắt.
- [ ] Nội dung chữ khớp từng ký tự với nguồn đã duyệt (ngày, giờ, địa điểm, tên, giá, số điện thoại); không còn chữ giữ chỗ.
- [ ] Ảnh đủ độ phân giải ở kích thước in thật; không còn ảnh giữ chỗ; mọi ảnh có nguồn và quyền dùng.
- [ ] Màu thương hiệu đúng giá trị in (CMYK/Pantone) theo `thuong-hieu.md`; chữ đen nhỏ là đen 100% K.
- [ ] Chữ không nhỏ hơn mức tối thiểu cho khoảng cách xem (luật thiết kế); font có giấy phép; font được nhúng hoặc chuyển thành hình
      nếu nhà in yêu cầu.
- [ ] QR quét được, ra đúng link đã duyệt.
- [ ] Các lớp hướng dẫn (`_mep-cat`, `_vung-an-toan`, ghi chú) đã ẩn hoặc không nằm trong vùng xuất.
- [ ] Logo đối tác đúng file gốc, đúng thứ tự.

## 2. Xuất file
1. Dùng **đúng cách** ghi trong `nha-in.md`:
   - plugin in của Figma mà team dùng (chuyển CMYK, gắn hồ sơ màu, thêm lề tràn và dấu cắt, xuất PDF/X); hoặc
   - PDF thường từ Figma (RGB) khi nhà in xác nhận họ tự chuyển màu; hoặc
   - chuyển sang công cụ dàn trang (InDesign, Illustrator) để xuất — việc này Owner hoặc người được giao làm.
   Không có cách nào được ghi → dừng, hỏi Owner.
2. Đặt tên file: `<VIỆC>_<ma>_<tên-ngắn>_<rộng>x<cao>mm_v<số>_<YYYY-MM-DD>.pdf`, không dấu, không khoảng trắng.
3. **Đo khổ file thật**, từng file: đọc khổ trang trong PDF (điểm ÷ 72 × 25,4 = mm; Owner xem được ở Document Properties của Acrobat). Khổ
   phải bằng khổ thành phẩm + lề tràn hai bên, lệch không quá 1 mm; file có dấu cắt thì đo khung lề tràn (BleedBox), file 1:10 thì
   nhân 10. Sai khổ → không gửi; sửa tỉ lệ khung hoặc cài đặt plugin rồi xuất lại, không nhờ nhà in co giãn. Ghi số đo vào
   `progress.md`.
   Mở lại file (hoặc nhờ Owner mở) kiểm tiếp: có lề tràn, không mất chữ, ảnh không vỡ. Nhà in có dịch vụ kiểm file thì
   đề xuất Owner dùng.
4. Cập nhật `danh-sach.csv`: `file_in`, `trang_thai = đã xuất`.

## 3. Phiếu gửi nhà in — `source_output/<VIỆC>/phieu-gui-nha-in.md`
Bảng: mã, tên file, khổ thành phẩm, lề tràn, tỉ lệ file (1:1 hoặc 1:10), số lượng, chất liệu, gia công (cán màng, bế, đục lỗ, khung), số mặt, ngày cần, nơi giao;
ghi chú màu đặc biệt; người liên hệ phía team (Owner điền). Sạch ngữ cảnh AI. Owner gửi.

## 4. Kiểm bản in thử (proof)
Khi Owner nhận bản in thử (bản giấy hoặc ảnh/PDF từ nhà in):
- So màu với mẫu màu thương hiệu (trong điều kiện ánh sáng ban ngày), so chữ, so vị trí cắt, đọc thử ở khoảng cách xem thật.
- Ghi kết quả vào `progress.md`: mã ấn phẩm, đạt/không, ảnh chụp, việc cần nhà in hay designer sửa.
- Owner quyết duyệt in hàng loạt. Sau khi in xong và Owner báo, `trang_thai = đã in`.

## Xong khi
**Cổng xuất in** xanh, phiếu gửi sẵn sàng; sau in: kết quả bản in thử đã ghi và Owner đồng ý. `Bước`: mọi file đã xuất → 8; bản in thử
được đồng ý (hoặc Owner cho bỏ) → 9, rồi skill `dong-viec`.
