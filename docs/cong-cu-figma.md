# Gõ một câu ra khối web trong Figma: nên dùng gì

Tổng hợp từ 10 lượt tra GitHub và tài liệu Figma, ngày 22/12/2026. Chưa cài hay chạy thử công cụ GitHub nào.
Số sao lấy từ bản lưu của trang, có thể cũ một tới hai tháng.

## Cách làm hằng ngày

1. Mở thư mục này trong Claude, gõ một câu: khối gì, cho ai, ngành gì. Ví dụ "Làm cục mở đầu cho web quán cà phê ở Đà Lạt, có đặt bàn".
2. Dán kèm link file Figma nếu muốn đặt vào file có sẵn; không có thì Claude tạo file nháp mới.
3. Claude dựng bản máy tính và bản điện thoại thẳng trong Figma, rồi gửi link.
4. Chưa ưng thì nói thẳng, Claude sửa đúng phần được nhắc.

Trong Figma, chữ là chữ thật và từng hình sửa được. Khung ảnh để trống, designer tự kéo ảnh vào.

**Giới hạn:** gói Starter hoặc ghế chỉ xem có 20 lượt gọi mỗi tháng. Ghế Full trên gói Professional có 5.000 lượt mỗi ngày.
Nguồn: https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/

## Dùng, để dành, tránh

| Việc | Công cụ | Quyết định |
|---|---|---|
| AI vẽ vào Figma | Kết nối chính thức của Figma, địa chỉ `https://mcp.figma.com/mcp` | **Dùng.** Claude, ChatGPT, Cursor, Gemini CLI, VS Code đều có trong danh sách hỗ trợ |
| Nút "chép rồi dán" ra lớp Figma, không tốn lượt | [figit dom-to-figma](https://github.com/figitdesign/web-to-figma), MIT | **Đáng thử tiếp.** Còn mới, ra mắt tháng 7/2026 |
| Đưa HTML vào Figma bằng tay | [html.to.design](https://html.to.design/docs/free-features) | Dự phòng. Miễn phí 10 lượt mỗi tháng |
| Lấy mã từ Figma cho developer | [FigmaToCode](https://github.com/bernaferrari/FigmaToCode), GPL-3.0 | **Dùng được.** Là plugin, designer tự bấm. Mã chỉ là bản nháp |
| Khối web mẫu để tham khảo | [shadcn/ui](https://github.com/shadcn-ui/ui), [Tailark](https://github.com/tailark/blocks), đều MIT | Tham khảo bố cục, không chép nguyên |
| Skill hướng thiết kế | [frontend-design](https://github.com/anthropics/skills/blob/main/skills/frontend-design/SKILL.md), Apache-2.0 | Không đưa vào: chủ yếu sinh mã (lý do ở `docs/bo-skill-cho-designer.md`). Phần chọn hướng đã có trong skill `khoi-web` |
| Plugin nối AI ngoài vào Figma | [figma-console-mcp](https://github.com/southleft/figma-console-mcp), [figwright](https://github.com/awdr74100/figwright) | Để dành. Cần cài Node, mã truy cập và giữ plugin mở |
| Tự gọi Gemini, ChatGPT để tranh luận | [codex-plugin-cc](https://github.com/openai/codex-plugin-cc), [PAL](https://github.com/BeehiveInnovations/pal-mcp-server) | Để đợt sau. Cần một người rành máy cài trên từng máy |

## Cẩn thận

- [Framelink](https://github.com/GLips/Figma-Context-MCP) bản 0.6.2 trở xuống có lỗ hổng nghiêm trọng CVE-2025-53967, đã vá ở 0.6.3. Nguồn: https://github.com/advisories/GHSA-gxw4-4fc5-9gr5
- figma-console-mcp có một báo cáo bên ngoài về 7 lỗ hổng, chưa rõ đã vá hết chưa: https://github.com/southleft/figma-console-mcp/issues/104
- [impeccable](https://github.com/pbakaus/impeccable) có thể tải thêm chương trình về máy ở lần chạy đầu. Chưa kiểm thì không cài.
- Gói Starter và Professional của Figma mặc định cho dùng nội dung để huấn luyện AI. Quản trị nhóm tắt được: https://help.figma.com/hc/en-us/articles/17725942479127

## Trước khi cài bất cứ thứ gì

1. Dùng kết nối chính thức trước. Đồ trên GitHub thì hỏi IT.
2. Xem đúng tên và đúng người phát hành, tránh tên na ná.
3. Mã truy cập Figma: chỉ quyền đọc nếu đủ, hạn ngắn nhất, không dán vào khung chat, xong thì xoá.
4. Thử trên bản sao của file.
5. File và bình luận từ người ngoài có thể chứa câu lệnh lừa AI. Đọc trước khi cho AI làm.
6. Không bật tự động duyệt mọi thao tác.

## 12 loại khối và phần phải có

| Khối | Phần phải có |
|---|---|
| Đầu trang | Logo, đường dẫn, nút chính, menu điện thoại |
| Mở đầu | Câu chính, câu phụ, nút chính, hình, bằng chứng tin cậy |
| Dải logo | Một câu dẫn, các logo |
| Điểm mạnh | Tiêu đề, 3 tới 6 mục |
| Cách hoạt động | Các bước theo thứ tự, nút |
| Sản phẩm, thực đơn | Nhóm, tên, mô tả, giá, hình |
| Bảng giá | Các gói, giá, thời hạn, quyền lợi, gói nên chọn, nút |
| Khách nói gì | Lời khách thật, tên, vai trò, ảnh |
| Thư viện ảnh | Ảnh, chú thích |
| Hỏi đáp | Câu hỏi, câu trả lời, lối liên hệ |
| Liên hệ, đăng ký | Tiêu đề, ô nhập hoặc nút, báo thành công và báo lỗi |
| Chân trang | Logo, nhóm đường dẫn, liên hệ, pháp lý, bản quyền |

Bảng 12 khối là kinh nghiệm chung, không trích từ nguồn nào.
