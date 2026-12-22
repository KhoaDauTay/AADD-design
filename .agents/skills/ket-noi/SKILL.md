---
name: ket-noi
description: Kiểm và nối các ứng dụng designer dùng (Figma, Trello, Shopify, Canva, Google Drive, Notion, trình duyệt) - cái nào đang dùng được, cái nào chưa, nối thế nào bằng lời dễ hiểu, và làm bằng đường nào khi không nối được. Dùng lần đầu mở workspace, khi designer nói "nối Trello", "không vào được Shopify", "kiểm kết nối", hoặc khi một lệnh báo lỗi quyền.
argument-hint: '[tên ứng dụng]'
---

# ket-noi — cái gì đang nối được

## Kiểm (chỉ đọc, không hỏi)
Với từng ứng dụng designer dùng, thử **một** lệnh đọc nhẹ: xem mình là ai, liệt kê bảng, xem tên cửa hàng. Ghi vào `.ai/ket-noi.md`:

| Ứng dụng | Đường đang dùng | Kết quả thử, ngày | Làm được | Chưa làm được |
|---|---|---|---|---|

Figma có hạn mức theo tháng thì thêm dưới bảng một dòng `Lượt Figma tháng <MM/YYYY>: khoảng <số>/<hạn mức>`, cộng sau mỗi việc.

File này nói về máy và tài khoản của riêng người đang dùng; chưa có thì tạo mới. Đưa workspace cho người khác thì bỏ file này ra. Quá 30 ngày hoặc gặp lỗi quyền thì kiểm lại. Thấy công cụ trong danh sách **chưa** có
nghĩa là đã nối; chỉ ghi "được" khi lệnh thử chạy ra kết quả. Không có lệnh nào để thử thì ghi và nói đúng như vậy: "mình không thấy kết nối nào cho Shopify", đừng nói
là đã thử.

## Chọn đường, theo thứ tự
1. **Kết nối chính thức** của ứng dụng: nhanh nhất, đọc lại được để kiểm.
2. **File xuất và nhập** (CSV): khi nhiều mục cùng sửa vài cột.
3. **Trình duyệt** do agent điều khiển: cho phần hai đường trên không làm được. Designer tự đăng nhập, agent không gõ mật khẩu.
4. **Hướng dẫn designer bấm tay**: khi cả ba đều không được, chỉ từng bước ngắn.

Từng ứng dụng làm được gì, thiếu gì, nối ở đâu: `docs/ket-noi.md`.

## Khi chưa nối
Nói một câu: thiếu gì, bấm ở đâu, ai bấm được. Mẫu cho app Claude: "Mở **Connectors** trong Claude, tìm Figma, bấm kết nối rồi đăng nhập". Luôn kèm
**một đường thay thế** ở mục trên, ví dụ "không nối được thì gửi mình file xuất, hoặc mình chỉ bạn bấm từng bước".
Designer hỏi "không nối được thì sao": cách làm được ngay lên đầu, rồi tối đa hai cách khác, mỗi cách một dòng. File xuất từ Trello chỉ để đọc, không nhập
ngược lại được.
Tài khoản công ty có thể cần quản trị viên thêm kết nối trước, rồi từng người mới đăng nhập.
Không cài đồ lạ trên mạng thay cho kết nối chính thức. Trong lúc chờ, làm tiếp phần không cần kết nối; việc có hình thì
đưa bản xem tạm theo mục 5 của `lam-nhanh`.
