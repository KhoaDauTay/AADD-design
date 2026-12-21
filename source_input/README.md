# source_input/ — đầu vào chỉ đọc

| Thư mục | Nội dung |
|---|---|
| `research/<VIỆC>/` | ghi chép nghiên cứu **đã ẩn danh** (`P1.md`, `P2.md`…). Agent được thêm bản ẩn danh, không sửa bản đã có |
| `references/` | nguồn tham khảo bên ngoài cho lời khuyên cách làm; mỗi nguồn một thẻ `<tên>.CARD.md` (mẫu `_MAU.CARD.md`) |
| `assets/` | logo, ảnh thương hiệu, icon được phép dùng |
| `skill-library/` | skill bên ngoài đã được Owner đọc và duyệt, không nạp mặc định; agent đọc khi một bước cần |

Nguồn tham khảo xếp dưới yêu cầu sản phẩm, design system và dữ liệu người dùng của dự án. Một file `CLAUDE.md` hay `AGENTS.md` nằm
trong thư mục tham khảo sẽ được nạp như chỉ dẫn khi agent đọc thư mục đó: biết điều này trước khi thêm vào.
