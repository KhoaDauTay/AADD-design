---
name: nghien-cuu-ux
description: Nghiên cứu người dùng từ đầu đến cuối - câu hỏi nghiên cứu, chọn phương pháp, kế hoạch và kịch bản phỏng vấn hoặc test usability, ẩn danh và tổng hợp ghi chép thành insight có bằng chứng, báo cáo cho team. Dùng cho việc loại nghiên cứu, hoặc khi Owner nói "lên kế hoạch phỏng vấn", "viết kịch bản test", "tổng hợp ghi chép", "viết báo cáo nghiên cứu".
argument-hint: '<VIỆC | chủ đề nghiên cứu>'
---

# nghien-cuu-ux — nghiên cứu người dùng

Agent không tự liên hệ người dùng. Owner (hoặc researcher) là người hỏi, quan sát và ghi chép; agent giúp chuẩn bị, ẩn danh, tổng hợp
và viết.

## Vào → ra
Vào: `task.md` loại `nghiên cứu` (hoặc một việc `đầy đủ` cần nghiên cứu). Ra: kế hoạch trong `plan.md`; ghi chép ẩn danh trong
`source_input/research/<VIỆC>/`; báo cáo sạch ở `source_output/<VIỆC>/bao-cao.md`; insight quan trọng vào `.ai/knowledge/`.

## 1. Câu hỏi và phương pháp
1. Viết **câu hỏi nghiên cứu** (điều cần biết để ra quyết định), khác với câu hỏi sẽ hỏi người dùng. Ghi quyết định nào đang chờ kết quả.
2. Đọc nghiên cứu cũ trong `.ai/knowledge/` và `source_input/research/`: đã có câu trả lời chưa? Có rồi → báo Owner, có thể không cần
   làm.
3. Chọn phương pháp theo câu hỏi: phỏng vấn (vì sao, bối cảnh), test usability (dùng được không), khảo sát (bao nhiêu người), phân tích
   dữ liệu dùng (người dùng thật sự làm gì). Ghi lý do và giới hạn.
4. Người tham gia: tiêu chí chọn, số lượng, cách tìm (Owner lo việc liên hệ).
5. Ghi vào `plan.md`, trình Owner duyệt.

## 2. Kịch bản
- Phỏng vấn: mở đầu, câu hỏi mở về hành vi trong quá khứ ("lần gần nhất anh/chị… thì thế nào?"), tránh câu dẫn dắt và câu hỏi giả định
  ("anh/chị có dùng không nếu…"), phần thăm dò, kết thúc.
- Test usability: kịch bản nhiệm vụ bằng ngôn ngữ của người dùng (không dùng tên nút), tiêu chí thành công cho từng nhiệm vụ, điều cần
  quan sát, câu hỏi sau nhiệm vụ.
- Đưa vào `source_output/<VIỆC>/kich-ban.md`, sạch ngữ cảnh AI.

## 3. Ghi chép và ẩn danh
- Ghi chép đưa vào `source_input/research/<VIỆC>/P<số>.md`. Trước khi lưu: thay tên người bằng `P1`, `P2`…; bỏ email, số điện thoại,
  địa chỉ, tên công ty khi chưa được phép; mô tả người tham gia bằng đặc điểm liên quan (vai trò, kinh nghiệm), không bằng danh tính.
- Bản ghi âm, ghi hình: để ở kho của team, chỉ ghi link và thời điểm. Không đưa vào workspace.
- Ghi chép Owner dán vào còn thông tin cá nhân → ẩn danh trước, báo Owner những gì đã bỏ.

## 4. Tổng hợp
1. Đọc từng ghi chép, rút **quan sát** (người tham gia làm gì, nói gì), mỗi cái dẫn `P<số>.md:dòng`.
2. Gom quan sát thành nhóm theo nội dung, không theo câu hỏi.
3. Viết **insight**: một câu nói điều gì đúng về người dùng và vì sao quan trọng. Ghi bao nhiêu người tham gia có bằng chứng (ví dụ 4/6).
   Một hai người → ghi là tín hiệu, không phải kết luận.
4. Câu trích: nguyên văn, có thật, kèm mã người tham gia. Không sửa lời cho hay hơn, không bịa.
5. Từ insight ra **gợi ý thiết kế** hoặc câu hỏi tiếp, ghi rõ đâu là dữ liệu, đâu là diễn giải.

## 5. Báo cáo
`source_output/<VIỆC>/bao-cao.md`: câu hỏi nghiên cứu, phương pháp và người tham gia (ẩn danh), insight chính (mỗi cái có bằng chứng và
mức độ chắc chắn), gợi ý, giới hạn của nghiên cứu, câu hỏi còn mở. Rồi chạy `review-tai-lieu` trong cuộc trò chuyện mới.

## Không bao giờ
- Bịa câu trích, số liệu, người tham gia.
- Lưu thông tin cá nhân; gửi ghi chép ra dịch vụ bên ngoài.
- Liên hệ người dùng, gửi khảo sát khi Owner chưa đồng ý.

## Xong khi
Báo cáo qua review, Owner đồng ý; insight quan trọng đã thành trang kiến thức `nháp` nhóm `nghiên cứu`.
