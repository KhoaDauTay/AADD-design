# Thư viện skill (không nạp mặc định)

Skill lấy từ bên ngoài, **đã được Owner đọc hết và duyệt**, nhưng không nạp mỗi phiên để đỡ tốn ngữ cảnh. Khi một bước cần, agent đọc
`SKILL.md` của skill đó ở đây và làm theo, miễn là không trái luật của workspace.

## Thêm một skill
1. Đọc hết `SKILL.md` và mọi file đi kèm. Dừng nếu thấy: tải chỉ dẫn từ URL lúc chạy, `curl | bash`, đọc thư mục ngoài workspace, gửi
   dữ liệu ra ngoài, hook, script mà không ai đọc được.
2. Chép thư mục skill vào đây: `source_input/skill-library/<tên>/`.
3. Tạo thẻ nguồn `source_input/references/<tên>.CARD.md` (mẫu `_MAU.CARD.md`): link repo, commit hoặc ngày đã chép, giấy phép, đã đọc
   những gì, dùng ở bước nào.
4. Thêm một dòng vào bảng dưới.

## Đang có

| Skill | Nguồn | Dùng ở bước | Thẻ nguồn |
|---|---|---|---|

Ứng viên đã khảo sát và lý do chọn: `docs/bo-skill-cho-designer.md`.
