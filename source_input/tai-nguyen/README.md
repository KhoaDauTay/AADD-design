# Nguyên liệu từ nhiều nguồn

Ảnh, minh hoạ, logo, video, nội dung đến từ công cụ hay người khác (Gemini, ChatGPT, Midjourney, Firefly, Canva, Google Drive, ảnh chụp,
kho ảnh, file khách gửi) đi qua đây trước khi vào thiết kế. Cách làm: skill `nhan-tai-nguyen`.

| Chỗ | Dùng để |
|---|---|
| `hop-nhan/` | Designer thả file vào. Agent chỉ đọc và chép đi, không xoá |
| `<VIỆC>/` | File đã kiểm quyền dùng và chất lượng, đã đổi tên |
| `so-nguon-goc.csv` | Sổ nguồn gốc: mỗi file một dòng. Không có trong sổ thì không được dùng trong thiết kế |

Cột `trang_thai` trong sổ: `chờ xác nhận quyền` | `dùng được` | `không dùng` (ghi lý do). Cột `anh_ai`: `có` / `không`.
