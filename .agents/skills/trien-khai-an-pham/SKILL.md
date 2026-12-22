---
name: trien-khai-an-pham
description: Bước 4 của việc ấn phẩm. Dựng từng ấn phẩm trong danh sách từ key visual và khung mẫu đã duyệt, đúng khổ in có lề tràn và vùng an toàn, cập nhật trạng thái từng dòng trong danh-sach.csv và ghi bằng chứng. Dùng khi Owner nói "triển khai", "làm tiếp các ấn phẩm", "chuyển khổ", "dựng nốt danh sách".
argument-hint: '<MÃ VIỆC> [mã ấn phẩm…]'
---

# trien-khai-an-pham — dựng từng ấn phẩm của lô

## Vào → ra
Vào: `plan.md` có hướng đã duyệt, khung mẫu trong Figma, `danh-sach.csv`, `nha-in.md`. Ra: mỗi ấn phẩm một khung trong trang AI,
`danh-sach.csv` cập nhật `trang_thai` và `link_figma`, bằng chứng trong `progress.md`.

## Thứ tự
1. Ấn phẩm **gốc** trước, **chuyển khổ** sau. Trong nhóm gốc, ấn phẩm có hạn sớm nhất hoặc in lâu nhất (khổ lớn, chất liệu đặc biệt) trước.
2. Làm theo lát: một ấn phẩm (hoặc một nhóm chuyển khổ của cùng một gốc) → kiểm → ghi → sang cái tiếp.
3. Sau 3–5 ấn phẩm đầu, gửi Owner xem nhanh trước khi làm nốt, để sửa hướng sớm nếu cần.

4. Trước ấn phẩm đầu tiên, ước lượng lượt gọi Figma cho cả lô theo mục `Giới hạn` trong `.agents/quy-trinh/day-du.md`. Không đủ thì báo Owner
   trước khi dựng; dựng nhiều khổ của cùng một gốc trong một lệnh.

## Dựng một ấn phẩm
1. Khung Figma = khổ thành phẩm + lề tràn mỗi cạnh (theo `nha-in.md`; chưa có thì 3 mm, khổ lớn 5 mm, và đánh dấu "chờ xác nhận").
   Tên khung: `<ma> / <tên> / <rộng>x<cao>mm`. Tỉ lệ dùng thống nhất trong cả file và ghi ở đầu trang AI.
   - Mặc định **1 mm = 2,8346 px** (72 ÷ 25,4), để PDF ra đúng khổ thật và 1 px chữ = 1 pt. Ví dụ A2 cộng lề tràn 3 mm: 426×600 mm =
     1207,56×1700,79 px. Đừng làm tròn sang 3 hay 4 px: file in sẽ to hơn thật.
   - Khổ lớn quá không tiện vẽ (backdrop): vẽ tỉ lệ 1:10, 1 mm = 0,28346 px, chỉ khi nhà in nhận file 1:10, và ghi rõ vào phiếu gửi.
   - Xong ấn phẩm đầu tiên, xuất thử một PDF và đo khổ (cách đo: skill `xuat-file-in`) trước khi dựng cả lô.
2. Đặt instance khung mẫu đúng tỉ lệ; thêm lớp `_mep-cat` và `_vung-an-toan` làm hướng dẫn.
3. Nền và ảnh tràn tới mép khung (hết lề tràn). Chữ, logo, QR nằm **trong** vùng an toàn.
4. Nội dung chữ lấy đúng nguyên văn theo cột `noi_dung` / nguồn đã duyệt. Không sửa câu chữ; thấy lỗi chính tả hay sai số → ghi
   `Câu hỏi mở`, không tự sửa.
5. Ảnh: dùng ảnh có quyền dùng, ghi nguồn vào cột `ghi_chu`. Kiểm độ phân giải ở kích thước in thật (ảnh rộng bao nhiêu px chia cho
   chiều rộng in tính bằng inch ≥ 300, khổ lớn ≥ 100–150).
6. Màu thương hiệu dùng biến/style của thư viện; ghi chú giá trị CMYK hay Pantone tương ứng ở khung nếu nhà in cần.
7. Mã QR: tạo từ link đã duyệt, đặt đủ cỡ, rồi ghi vào `progress.md` là đã quét thử (Owner hoặc agent quét từ ảnh chụp khung).

## Nếu team dùng Figma Buzz cho phần chuyển khổ hàng loạt
Figma Buzz có tính năng tạo nhiều ấn phẩm từ một bảng CSV/XLSX. Có thể xuất các cột nội dung của `danh-sach.csv` làm dữ liệu. Chỉ dùng
khi Owner đồng ý; kết quả vẫn phải kiểm từng ấn phẩm như trên, và vẫn phải xuất file in theo `nha-in.md` (Buzz không làm file in chuẩn).

## Ghi trạng thái
- Cột `trang_thai`: `chưa làm` → `đang làm` → `chờ review` → `cần sửa` → `chờ duyệt` → `đã duyệt` → `đã xuất` → `đã in`.
- Ai đổi: dựng xong và tự kiểm đạt → `chờ review`. Review xong → `chờ duyệt`, hoặc `cần sửa` nếu còn `SỬA`; sửa xong lại về `chờ review`.
  Xuất file xong → `đã xuất` (skill `xuat-file-in`). Owner báo đã in → `đã in`.
- `đã duyệt` chỉ ghi khi Owner nói ấn phẩm đó đã được duyệt (ghi ai duyệt, ngày vào `ghi_chu`).
- Mỗi ấn phẩm xong một dòng `Bằng chứng` trong `progress.md`: mã ấn phẩm, link khung, đã kiểm gì (khổ, lề tràn, vùng an toàn, độ phân
  giải ảnh, QR, nội dung khớp nguồn), kết quả.
- Mỗi lần cập nhật, ghi tổng ở `Đang ở`: "12/30 chờ review, 3 cần sửa, hạn chốt file 15/02". Chậm so với hạn → báo Owner.

## Xong khi
Mọi dòng của đợt đang làm ở `chờ review` trở lên và có bằng chứng `đạt`; bước tiếp theo là review trong phiên mới. Hạn khác nhau thì chia
đợt: đợt gấp đi review, duyệt, xuất trước, không phải chờ cả lô. `Bước` trong `progress.md` ghi theo đợt chậm nhất. Mọi dòng đã `chờ review` trở lên → `Bước: 5`.
