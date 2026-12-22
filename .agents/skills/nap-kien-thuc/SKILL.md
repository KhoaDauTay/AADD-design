---
name: nap-kien-thuc
description: Bước 2. Nạp hoặc cập nhật kiến thức (.ai/knowledge/) cho một việc - sản phẩm đang chạy trông và hoạt động thế nào, design system có gì dùng được, nghiên cứu cũ nói gì - đối chiếu với nguồn và viết trang kiến thức nháp. Dùng khi bắt đầu hoặc kết thúc một việc, hoặc khi Owner nhờ "ghi lại kiến thức về <chủ đề>".
argument-hint: '<VIỆC | chủ đề>'
---

# nap-kien-thuc — nạp kiến thức

## Vào → ra
Vào: `task.md` của việc (hoặc một chủ đề). Ra: trang `.ai/knowledge/<chủ-đề>.md` ở mức `nháp`, dòng `KB` trong `task.md` đã điền,
`.ai/knowledge/index.md` có dòng mới.

## Các bước
1. Tìm trước: mở `.ai/knowledge/index.md`, tìm theo từ khoá của việc. Có trang liên quan → đọc, kiểm còn đúng không (ngày
   `kiểm lần cuối`, nguồn còn mở được không).
2. Xác định việc này chạm tới gì: màn hình, luồng, component, khái niệm sản phẩm, nhóm người dùng.
3. Chụp **hiện trạng** từ nguồn cao nhất có thể (thứ tự trong `.agents/rules/01-nguon-su-that.md`):
   - file Figma đã phát hành: lấy ảnh chụp và cấu trúc khung qua connector Figma, ghi link có `node-id`;
   - sản phẩm đang chạy: nhờ Owner gửi ảnh chụp (hoặc mở trình duyệt nếu Owner cho phép), ghi ngày chụp, lưu vào
     `.ai/work/<VIỆC>/anh/`.
4. Liệt kê thứ trong **design system** dùng được: component, variant, biến liên quan (tìm qua connector Figma trong thư viện của gói
   dự án). Ghi tên chính xác như trong thư viện.
5. Nghiên cứu cũ liên quan: đọc `source_input/research/` và các trang kiến thức nhóm `nghiên cứu`. Mỗi insight dẫn về ghi chép gốc.
6. Phân loại từng tài liệu đã đọc trong `.ai/knowledge/_catalog/<nguồn>.md`: `hiện hành` (đã kiểm khớp sản phẩm), `tự nhận hiện hành`
   (ghi là hiện hành nhưng chưa kiểm), `chưa kiểm`, `lý do` (chỉ giải thích vì sao), `cũ`, `bị thay thế`.
7. Viết trang theo mẫu `.ai/knowledge/_templates/page.md`, `trạng thái: nháp`. Mỗi khẳng định một nguồn mở được.
8. Chỗ Figma đã phát hành khác sản phẩm đang chạy, hoặc tài liệu khác thực tế → ghi `.ai/knowledge/_catalog/conflicts.md`, đưa vào
   `Câu hỏi mở` của việc. Không tự chọn bên nào đúng.
9. Điền dòng `KB` trong `task.md`: các trang đã đọc/viết, hoặc `không có gì liên quan`.

## Không bao giờ
- Đánh dấu trang `đã kiểm`; chỉ Owner làm.
- Dùng tài liệu `chưa kiểm` làm lý do cho quyết định.
- Chép thông tin cá nhân hay ảnh có mặt người vào kiến thức.

## Xong khi
Dòng `KB` đã điền, mọi chỗ lệch đã thành câu hỏi, cổng phương án được kiểm (danh sách trong `.agents/quy-trinh/day-du.md`). Cổng xanh → ghi
`Bước: 3` vào `progress.md`.

## Thêm cho việc `ấn phẩm` và `website`
- Đọc `projects/<tên>/thuong-hieu.md`. Thiếu màu in (CMYK/Pantone) hay font chưa rõ giấy phép → `Câu hỏi mở`.
- Việc `ấn phẩm`: đọc `projects/<tên>/nha-in.md` cho nhà in sẽ dùng; thiếu thông số → hỏi Owner trước khi qua cổng. Tìm ấn phẩm cũ của
  cùng sự kiện hay cùng loại (ảnh chụp, file Figma) để giữ nhất quán.
- Việc `website`: chụp site đang chạy (nếu có), liệt kê đường dẫn đang được quảng cáo hay in trên ấn phẩm (không được đổi tuỳ tiện).
- Liệt kê nguyên liệu đã có trong `source_input/tai-nguyen/so-nguon-goc.csv` dùng lại được; nguyên liệu còn thiếu ghi vào `plan.md`.
