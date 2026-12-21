---
name: tai-lieu
description: Viết tài liệu giải thích cho người đọc - hướng dẫn dùng design system, giải thích một luồng, đề xuất cho PO, tài liệu onboarding - kèm sơ đồ khi cần. Dùng khi Owner nhờ "viết tài liệu", "giải thích luồng này", "viết đề xuất".
argument-hint: '<chủ đề, người đọc>'
---

# tai-lieu — viết tài liệu cho người

## Các bước
1. Hỏi (nếu chưa rõ): ai đọc, họ cần làm gì sau khi đọc, độ dài mong muốn.
2. Lấy nội dung từ nguồn có thẩm quyền (thứ tự trong `.agents/rules/01-nguon-su-that.md`); mỗi khẳng định quan trọng dẫn nguồn.
3. Bố cục: điều quan trọng nhất trước; một đoạn một ý; dùng bảng khi so sánh, sơ đồ khi có luồng hoặc quan hệ, ảnh khung Figma khi nói
   về giao diện.
4. Phần giải thích được phép dài để người đọc thật sự hiểu; không tham chiếu trống kiểu "xem mục 3", nói lại ý bằng một câu.
5. Ghi vào `source_output/<VIỆC>/` (hoặc `source_output/<chủ-đề>/` khi không có việc), sạch ngữ cảnh AI.
6. Tài liệu quan trọng (đề xuất, hướng dẫn dùng chung) → chạy `review-tai-lieu` trong cuộc trò chuyện mới trước khi gửi.

## Xong khi
Người đọc dùng được mà không cần hỏi lại; Owner đã đọc.
