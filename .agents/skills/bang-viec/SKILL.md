---
name: bang-viec
description: Bảng trạng thái mọi việc trong .ai/work/ - đang ở bước nào, cổng tiếp theo xanh hay đỏ và vì sao, điều gì đang chờ Owner. Chỉ đọc; không sửa file nào. Dùng khi Owner hỏi "đang có việc gì", "việc nào đang kẹt", gõ /bang-viec, hoặc lúc bắt đầu phiên.
argument-hint: '[<VIỆC> ...]'
---

# bang-viec — trạng thái mọi việc (chỉ đọc)

Không sửa file, không ghi ra ngoài. Cổng đỏ thì báo, không vá. Có thể truyền một hoặc vài mã việc; không truyền → tất cả.

## Các bước
1. Liệt kê các thư mục trong `.ai/work/` (bỏ thư mục bắt đầu bằng `_`). Việc có `viec.md` là đường nhanh: chỉ lấy `Trạng thái`,
   `Bước tiếp theo`, số mục còn thiếu nội dung và link Figma; không kiểm cổng. Việc `đã chốt` gom vào một dòng cuối bảng, gợi ý đóng bằng skill `dong-viec`.
2. Mỗi việc: lấy số đầu dòng `Bước` trong `progress.md` và `Loại` trong `task.md`, chọn **cổng tiếp theo**:

   | Loại | Bước | Cổng tiếp theo |
   |---|---|---|
   | `đầy đủ` | 1–2 | phương án |
   | `đầy đủ` | 3 | thiết kế |
   | `đầy đủ` | 4–5 | trình |
   | `đầy đủ` | 6–7 | bàn giao |
   | `đầy đủ`, `nhỏ`, `lỗi` | 8–9 | đóng |
   | `nhỏ`, `lỗi` | 1–3 | thiết kế |
   | `nhỏ`, `lỗi` | 4–5 | trình |
   | `nhỏ`, `lỗi` | 6–7 | bàn giao |
   | `nghiên cứu` | mọi bước | đóng |
   | `ấn phẩm` | 1–2 | phương án |
   | `ấn phẩm` | 3 | thiết kế |
   | `ấn phẩm` | 4–5 | trình |
   | `ấn phẩm` | 6–7 | xuất in (bước 6: chờ Owner duyệt từng ấn phẩm) |
   | `ấn phẩm` | 8–9 | đóng |
   | `website` | như `đầy đủ` | như `đầy đủ` |
   | `đào tạo` | 1–2 | Owner duyệt lộ trình |
   | `đào tạo` | 3–6 | đóng |
   | `đồng bộ` | mọi bước | đóng (tiến độ: đếm `kiem_lai` trong `doi-chieu.csv`) |

   Dòng `Bước` không bắt đầu bằng số (việc không theo mẫu): ghi `không theo mẫu`, không kiểm cổng; tóm tắt một câu từ dòng `Đang ở`.
3. Kiểm cổng theo danh sách trong `.agents/quy-trinh/day-du.md`, **từng việc một**, bằng cách đọc file. Giữ lại các điều chưa đạt.
4. Việc có `danh-sach.csv`: đếm số dòng theo `trang_thai` (ví dụ `30: 8 đã duyệt, 12 chờ duyệt, 4 cần sửa, 6 chưa làm`). Có dòng `đã duyệt`
   thì kiểm thêm cổng xuất in cho riêng các dòng đó, dù cả lô còn ở bước trước.
   Việc có `doi-chieu.csv`: đếm theo **mã mục**, theo năm nhóm ở mục 5 của skill `dong-bo-du-lieu`; không đếm số dòng.
   Việc có `Hạn`: so với hôm nay; còn ít hơn số ngày cần (ấn phẩm: so với `Hạn chốt file`) → đánh dấu `TRỄ` hoặc `SÁT HẠN`.
5. `Câu hỏi mở` chưa đánh dấu, dòng `Duyệt: chờ`, chưa có `Chốt thiết kế`: đó là điều chờ Owner.

## Kết quả
Một bảng, việc kẹt lên đầu. Chỉ có việc đường nhanh (`viec.md`) thì dùng bảng ngắn, không có chữ "cổng":

| Việc | Đang ở đâu | Cần bạn |
|---|---|---|

Có việc đường đầy đủ thì dùng bảng này:

| Việc | Loại | Bước | Hạn | Tiến độ lô | Cổng tiếp | Kết quả | Chờ Owner |
|---|---|---|---|---|---|---|---|

- Kết quả: `xanh`, hoặc `đỏ:` kèm lý do ngắn nhất.
- Chờ Owner: câu hỏi mở, duyệt phương án, chốt thiết kế, chuyển khung sang trang chính thức; để trống nếu không có.
- Dưới bảng, tối đa 3 dòng: nên làm việc nào tiếp và vì sao.
- Không lưu báo cáo trừ khi Owner bảo; khi đó ghi `.ai/log/bang-viec/<YYYY-MM-DD>.md`.
