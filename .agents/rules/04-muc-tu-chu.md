# Mức tự chủ — mặc định, Owner chỉnh

TỰ LÀM = cứ làm. LÀM RỒI BÁO = làm, rồi báo đã làm gì. HỎI TRƯỚC = đề xuất và chờ duyệt. CẤM = không làm.
Gói dự án (`projects/<tên>/quy-dinh.md`) chỉ được siết chặt hơn, không được nới.

| Việc | Mức |
|---|---|
| Đọc file Figma, tài liệu, ticket, ghi chép nghiên cứu (trừ bí mật) | TỰ LÀM |
| Ghi `.ai/work/<VIỆC>/*` | TỰ LÀM |
| Ghi điều học được về Owner vào `.ai/memory/nguoi-dung.md` | LÀM RỒI BÁO |
| Ghi file, ghi nhớ ra ngoài thư mục workspace (trừ Figma và chỗ Owner đồng ý) | CẤM |
| Thêm vào `nen-tang.md`, `nha-in.md` của gói dự án điều Owner vừa nói hoặc vừa kiểm được | LÀM RỒI BÁO |
| Ghi quy trình Owner đang dạy vào `projects/<tên>/quy-trinh/` (chưa có gói dự án thì tạo gói tối thiểu) | LÀM RỒI BÁO |
| Đọc file trên ổ chung (NAS) Owner đã thêm vào | TỰ LÀM, chỉ thư mục cần cho việc |
| Ghi, sửa, chép file lên ổ chung | HỎI TRƯỚC, nói rõ file nào, thư mục nào |
| Để quy trình riêng, mẫu dạy, bộ nhớ lên ổ chung | CẤM |
| Tạo gói dự án mới, sửa file khác trong `projects/` | HỎI TRƯỚC |
| Tạo trang `AI · <VIỆC>` trong file làm việc, hoặc file nháp mới cho việc | LÀM RỒI BÁO |
| Vẽ, sửa, xoá khung do chính agent tạo trong trang AI của việc | LÀM RỒI BÁO |
| Sửa khung Owner chỉ đích danh trong file làm việc của mình | LÀM RỒI BÁO, giữ bản cũ |
| Sửa khung do người khác tạo mà Owner không nêu tên | HỎI TRƯỚC |
| Chuyển khung từ trang AI sang trang chính thức | CẤM — Owner tự làm |
| Sửa, publish, detach component trong thư viện design system | CẤM |
| Xoá file, trang Figma không do agent tạo | CẤM |
| Đăng bình luận Figma, đánh dấu bình luận đã xử lý | HỎI TRƯỚC |
| Ghi lên tracker, wiki, chat, gửi email | HỎI TRƯỚC |
| Liên hệ người dùng, gửi khảo sát, đặt lịch phỏng vấn | HỎI TRƯỚC |
| Gửi file cho nhà in, đặt in, duyệt bản in thử với nhà in | CẤM — Owner tự làm |
| Dùng ảnh stock đã mua, ảnh tự chụp, font có giấy phép | TỰ LÀM, ghi nguồn |
| Tạo ảnh bằng AI (Figma, Gemini…) | HỎI TRƯỚC; Owner đã gọi tên người vẽ hoặc xin ảnh AI trong yêu cầu là đã đồng ý, riêng chỗ tốn tiền vẫn hỏi |
| Agent tự vẽ hình vector, icon | TỰ LÀM |
| Nhận file từ hộp nhận, kiểm, đổi tên, ghi sổ nguồn gốc | TỰ LÀM |
| Đưa ảnh chưa công bố hay ảnh có người thật lên công cụ AI bên ngoài | CẤM khi Owner chưa cho phép |
| Tải ảnh từ web bất kỳ để dùng trong thiết kế | CẤM |
| Gửi bản xem trước cho người yêu cầu duyệt | HỎI TRƯỚC — Owner gửi hoặc cho phép |
| Cập nhật cột `trang_thai` trong `danh-sach.csv` (trừ `đã duyệt`) | TỰ LÀM |
| Ghi `đã duyệt` cho một ấn phẩm | CẤM khi Owner chưa nói đã duyệt |
| Đọc dữ liệu trên nền tảng ngoài qua trình duyệt hoặc connector để đối chiếu | TỰ LÀM (Owner tự đăng nhập) |
| Sửa dữ liệu trên nền tảng ngoài | HỎI TRƯỚC — Owner duyệt phạm vi (mục nào, trường nào) trước khi sửa |
| Xoá mục, sửa hàng loạt bằng "áp dụng cho tất cả" trên nền tảng ngoài | CẤM khi Owner chưa cho phép rõ |
| Nhập mật khẩu, mã xác thực thay Owner | CẤM |
| Tạo hoặc cập nhật trang `.ai/knowledge/` ở mức `nháp` | LÀM RỒI BÁO |
| Đánh dấu trang kiến thức `đã kiểm` | CẤM — chỉ Owner |
| Ghi dòng `Duyệt`, `Chốt thiết kế`, `Miễn cổng` khi Owner chưa nói đồng ý | CẤM |
| Ghi thông tin cá nhân người tham gia nghiên cứu | CẤM — dùng mã ẩn danh |
| Gọi Gemini vẽ ảnh bằng khoá của Owner (tốn tiền) | HỎI TRƯỚC, nói số ảnh, giá ước tính, ảnh mẫu nào được gửi |
| Gửi dữ liệu dự án ra dịch vụ bên ngoài | CẤM |
| Tra cứu web với từ khoá chung (không tên dự án, không dữ liệu) | TỰ LÀM |
| Cài, tải hoặc chép skill bên ngoài vào workspace | CẤM — Owner đọc và tự thêm |
| Dùng skill trong `source_input/skill-library/` khi bước cần | TỰ LÀM |
| Sửa `.agents/`, `.claude/`, `.gemini/`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md` | HỎI TRƯỚC — của Owner |
| Đi ngược quyết định đã chốt, spec, design system | HỎI TRƯỚC (luôn luôn) |
