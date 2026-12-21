---
name: tiep-tuc
description: Tiếp tục một việc trong cuộc trò chuyện mới - đọc tiến độ, tiêu chí và quyết định của việc, kiểm cổng tiếp theo, báo đang ở đâu, bước tiếp theo và điều đang chờ Owner. Chỉ đọc; không làm tiếp cho tới khi Owner bảo. Dùng khi Owner nói "tiếp tục <VIỆC>", "đang làm tới đâu rồi", hoặc gõ /tiep-tuc <VIỆC>.
argument-hint: '<VIỆC | tên thư mục việc>'
---

# tiep-tuc — nhặt lại một việc (chỉ đọc)

Không có mã việc → chạy skill `bang-viec`, rồi hỏi Owner chọn việc nào. Dừng ở đó.

Skill này chỉ **nạp lại ngữ cảnh và báo cáo**. Không sửa file, không ghi Figma, không ghi tracker. Chỉ làm bước tiếp khi Owner bảo,
theo `.agents/rules/02-quy-trinh.md`.

## Các bước
1. Kiểm `.ai/work/<VIỆC>/` có tồn tại. Không có → nói vậy, gợi ý chạy `nhan-viec`, dừng.
2. Đọc theo thứ tự, chỉ những file này:
   - `progress.md`: dòng `Bước`, `Đang ở`, `Bước tiếp theo`, `Vòng review`, mục `Đã thử mà hỏng`, sổ phát hiện gần nhất;
   - `task.md`: `Loại`, `Duyệt`, `File Figma`, `Trang AI`, các tiêu chí, `Câu hỏi mở` chưa đánh dấu;
   - `decisions.md`: các dòng `CHỐT` và các điều cấm (ví dụ "không đổi luồng");
   - `plan.md` chỉ khi `Bước` từ 3 trở lên và file có nội dung.
   Chưa mở Figma, kiến thức hay nguồn khác cho tới khi bước tiếp theo cần.
3. Chọn **cổng tiếp theo** theo bảng trong skill `bang-viec` (loại + số bước), kiểm cổng đó bằng cách đọc file.
4. Việc liên quan được nhắc trong `progress.md` hoặc `task.md` (việc cha, việc chặn): chỉ đọc mã và dòng `Đang ở`.

## Kết quả
Ngắn:

```
<VIỆC> — <loại>, bước <n>
Đang ở: <một câu>
Bước tiếp theo: <một câu>
Cổng <tên>: xanh | đỏ: <lý do ngắn>
Chờ Owner: <câu hỏi mở, duyệt, chốt…> (để trống nếu không có)
Điều cấm đã chốt: <từ decisions.md> (để trống nếu không có)
Figma: <link trang AI hoặc trang chính thức>
```

Kết thúc bằng một câu hỏi: "Làm tiếp <bước tiếp theo> nhé?". Không tự bắt đầu.
