---
name: tiep-tuc
description: Tiếp tục một việc trong cuộc trò chuyện mới - tìm việc theo tên hay mã, đọc tiến độ, báo ngắn đang ở đâu, rồi làm luôn bước tiếp theo nếu không phải chờ Owner. Chỉ hỏi tình hình thì chỉ báo cáo. Dùng khi Owner nói "làm tiếp cái poster", "tiếp tục <VIỆC>", "đang làm tới đâu rồi", hoặc gõ /tiep-tuc <VIỆC>.
argument-hint: '<VIỆC | tên thư mục việc>'
---

# tiep-tuc — nhặt lại một việc

**Tìm việc.** Owner thường gọi bằng tên ("cái poster", "web quán cà phê"), không bằng mã. So lời nói với tên thư mục trong `.ai/work/`, dòng
tiêu đề và `Muốn gì` của `viec.md`, tiêu đề của `task.md`. Khớp một việc → dùng luôn, nói tên việc. Khớp nhiều → hỏi chọn. Không nói việc nào:
chỉ có một việc đang dở thì dùng luôn, có nhiều thì chạy skill `bang-viec` rồi hỏi.

**Làm hay chỉ báo.** "Làm tiếp", "tiếp tục" là lời bảo làm: báo ngắn rồi làm luôn. "Tới đâu rồi", "còn gì" là câu hỏi: chỉ đọc và báo.

## Các bước
1. Kiểm `.ai/work/<VIỆC>/` có tồn tại. Không có → xem `.ai/archive/` có thư mục tên đó không (chỉ xem tên): có thì hỏi Owner mở
   lại không; không có thì nói vậy và hỏi có làm mới không.
   Việc có `viec.md` (đường nhanh): đọc file đó, báo trong ba dòng, bỏ qua bước 2–4 và khung báo cáo, rồi sang mục "Rồi làm tiếp".
   Bước tiếp cần Figma mà chưa nối: đưa bản xem tạm theo mục 5 của `lam-nhanh`.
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

## Rồi làm tiếp
Owner đã bảo làm thì bắt đầu `Bước tiếp theo` ngay bằng skill của bước đó. Chỉ dừng và hỏi **một** câu khi:
- đang chờ Owner: câu hỏi mở, duyệt phương án, chọn hướng, chốt, chuyển khung sang trang chính thức;
- cổng đỏ vì điều chỉ Owner gỡ được (đỏ vì thiếu ghi chép thì tự làm nốt phần thiếu, không sửa file chỉ để qua cổng);
- bước tiếp ghi ra ngoài hoặc cần hỏi trước theo `.agents/rules/04-muc-tu-chu.md`;
- bước tiếp là review mà chính cuộc trò chuyện này đã vẽ: nhờ Owner mở cuộc trò chuyện mới và nói "làm tiếp <tên việc>".
