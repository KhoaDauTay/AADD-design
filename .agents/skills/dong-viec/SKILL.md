---
name: dong-viec
description: Bước cuối của mọi việc. Kiểm cổng đóng, điền số đo, rút bài học dùng lại được, rồi chuyển thư mục việc vào kho lưu trữ. Dùng khi Owner nói "xong rồi", "đóng việc", "cất việc này đi", "bỏ việc này", hoặc sau khi giao xong bản cuối.
argument-hint: '<VIỆC>'
---

# dong-viec — đóng một việc

Chỉ đóng khi Owner nói xong hoặc bỏ. Agent thấy đủ điều kiện thì đề nghị, không tự đóng. "Xong rồi" mà chưa rõ là chốt bản vẽ hay đóng cả
việc thì hỏi một câu.

## Đường nhanh (`viec.md`)
1. `Trạng thái` phải là `đã chốt <ngày>`. Chưa → hỏi Owner chốt bản nào.
2. Mục `Còn thiếu nội dung` còn dòng chưa đánh dấu → nhắc Owner; Owner vẫn muốn đóng thì ghi vào `Đã quyết`.
3. Làm phần **Bài học** và **Cất** dưới đây.

## Đường đầy đủ
1. Kiểm **cổng đóng** trong `.agents/quy-trinh/day-du.md`. Đỏ → liệt kê thiếu gì, làm nốt phần agent làm được, hỏi phần của Owner.
2. Điền `Số đo` trong `progress.md` từ sổ phát hiện và bảng bằng chứng. Không có số liệu thì ghi `không đo`, không đoán.
3. Loại `đầy đủ`, `website`: cập nhật trang kiến thức liên quan bằng skill `nap-kien-thuc` (mức `nháp`).
4. Làm phần **Bài học** và **Cất**.

## Bài học
Lỗi lặp lại, hoặc bẫy của công cụ mà lần sau chắc gặp → một dòng có ngày trong `.ai/memory/MEMORY.md`. Điều học được về
Owner → `.ai/memory/nguoi-dung.md`. Không có thì thôi, đừng viết cho có.
Không ghi tên khách, giá hay dữ liệu dự án vào đó.

## Cất
1. Ghi dòng cuối vào `progress.md` hoặc `viec.md`: `Đóng: Owner, <ngày>`; việc bỏ dở: `Bỏ: Owner, <ngày>, vì <lý do>` (không cần qua cổng).
2. Chuyển nguyên thư mục `.ai/work/<VIỆC>/` sang `.ai/archive/<VIỆC>/`. Đã có tên đó → thêm ngày vào tên, không ghi đè.
3. Không đụng `source_output/<VIỆC>/`, file Figma và ticket trên tracker.

**Mở lại**: Owner bảo làm tiếp việc đã đóng → chuyển thư mục về `.ai/work/`, ghi ngày mở lại, rồi theo skill `tiep-tuc` hoặc `gop-y`.

## Báo
Một dòng: đã đóng việc gì, sản phẩm cuối ở link nào, còn gì để ngỏ.
