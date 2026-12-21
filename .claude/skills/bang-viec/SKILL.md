---
name: bang-viec
description: Bảng trạng thái mọi việc trong .ai/work/ - đang ở bước nào, cổng tiếp theo xanh hay đỏ và vì sao, điều gì đang chờ Owner. Chỉ đọc; không sửa file nào. Dùng khi Owner hỏi "đang có việc gì", "việc nào đang kẹt", gõ /bang-viec, hoặc lúc bắt đầu phiên.
argument-hint: '[<VIỆC> ...]'
---

# bang-viec — trạng thái mọi việc (chỉ đọc)

Không sửa file, không ghi ra ngoài. Cổng đỏ thì báo, không vá. Có thể truyền một hoặc vài mã việc; không truyền → tất cả.

## Các bước
1. Liệt kê các thư mục trong `.ai/work/` (bỏ `_template`).
2. Mỗi việc: lấy số đầu dòng `Bước` trong `progress.md` và `Loại` trong `task.md`, chọn **cổng tiếp theo**:

   | Loại | Bước | Cổng tiếp theo |
   |---|---|---|
   | `đầy đủ` | 1–2 | phương án |
   | `đầy đủ` | 3 | thiết kế |
   | `đầy đủ` | 4–5 | trình |
   | `đầy đủ` | 6 | bàn giao |
   | mọi loại | 7–9 | đóng |
   | `nhỏ`, `lỗi` | 1–3 | thiết kế |
   | `nhỏ`, `lỗi` | 4–5 | trình |
   | `nhỏ`, `lỗi` | 6 | bàn giao |
   | `nghiên cứu` | mọi bước | đóng |

   Dòng `Bước` không bắt đầu bằng số (việc không theo mẫu): ghi `không theo mẫu`, không kiểm cổng; tóm tắt một câu từ dòng `Đang ở`.
3. Kiểm cổng theo danh sách trong `.claude/rules/02-quy-trinh.md`, **từng việc một**, bằng cách đọc file. Giữ lại các điều chưa đạt.
4. `Câu hỏi mở` chưa đánh dấu, dòng `Duyệt: chờ`, chưa có `Chốt thiết kế`: đó là điều chờ Owner.

## Kết quả
Một bảng, việc kẹt lên đầu:

| Việc | Loại | Bước | Cổng tiếp | Kết quả | Chờ Owner |
|---|---|---|---|---|---|

- Kết quả: `xanh`, hoặc `đỏ:` kèm lý do ngắn nhất.
- Chờ Owner: câu hỏi mở, duyệt phương án, chốt thiết kế, chuyển khung sang trang chính thức; để trống nếu không có.
- Dưới bảng, tối đa 3 dòng: nên làm việc nào tiếp và vì sao.
- Không lưu báo cáo trừ khi Owner bảo; khi đó ghi `.ai/log/bang-viec/<YYYY-MM-DD>.md`.
