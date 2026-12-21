---
name: kiem-kb
description: Khám sức khoẻ kho kiến thức (.ai/knowledge/) - trang quá hạn, link Figma hỏng, khẳng định không có nguồn, nguồn chưa phân loại, xung đột chưa xử lý. Chỉ báo cáo; không sửa trang kiến thức hay tài liệu nguồn. Dùng khi Owner nói "kiểm kiến thức", "soát KB", hoặc định kỳ mỗi tháng.
---

# kiem-kb — khám kho kiến thức (chỉ báo cáo)

## Các bước
1. Liệt kê các trang trong `.ai/knowledge/` (bỏ `_templates/`, `_catalog/`). Đối chiếu với `index.md`: trang thiếu trong index, dòng
   index trỏ tới trang không còn.
2. Mỗi trang, kiểm:
   - `kiểm lần cuối` cũ hơn 90 ngày → `quá hạn`;
   - mỗi khẳng định ở mục `Hiện trạng` có nguồn mở được không; link Figma còn mở được không (thử qua connector, chỉ đọc);
   - nguồn trong phần đầu trang có trong `_catalog/` với trạng thái chưa; nguồn `cũ` hay `bị thay thế` mà vẫn được dẫn;
   - trang nhóm `nghiên cứu`: insight có dẫn về ghi chép gốc với mã người tham gia không.
3. `_catalog/conflicts.md`: xung đột mở quá 30 ngày.

## Kết quả
Bảng: trang, vấn đề, mức (`chặn` = đang dẫn sai / `nên sửa` / `nhỏ`), đề xuất. Không tự sửa; Owner bảo thì chạy `nap-kien-thuc` cho
trang đó.
