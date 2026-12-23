# Kết nối: cái gì nối được, làm được gì

Kiểm ngày 22/12/2026. Bảng này nói từng ứng dụng **làm được gì**, đúng cho mọi người. Tài khoản của bạn **đang nối được gì** nằm ở
`.ai/ket-noi.md` trên máy bạn; nói "kiểm kết nối" để tạo hoặc cập nhật.

## Từng ứng dụng

| Ứng dụng | Đường nối | Làm được | Chưa làm được |
|---|---|---|---|
| **Figma** | kết nối chính thức | tạo file, vẽ, sửa, đọc, chụp khung (đã chạy thử) | gói Starter hoặc ghế chỉ xem: 20 lượt mỗi tháng |
| **Trello** | kết nối chính thức cho Claude, ChatGPT, Cursor (mới đọc tài liệu) | xem, tạo, sửa, chuyển, lưu trữ thẻ; danh sách; checklist; nhãn; tìm kiếm | bình luận, file đính kèm, trường tuỳ chỉnh; xoá; mỗi kết nối một workspace |
| **Shopify** | kết nối chính thức cho Claude, ChatGPT, Gemini (mới đọc tài liệu) | sản phẩm, bộ sưu tập, ảnh, tồn kho, mã giảm giá, sửa giao diện có xem trước | hoàn tiền, huỷ đơn, thanh toán, thuế, tên miền, xoá giao diện; sửa số lượng lớn có thể dừng giữa chừng |
| **Trình duyệt trong app Claude** | có sẵn (đã chạy thử) | mọi thứ designer tự làm được trên web, sau khi tự đăng nhập | chậm hơn kết nối; cần app Claude trên máy đang mở |
| **Chrome có tiện ích Claude** | cài tiện ích (đã chạy thử) | như trên, dùng sẵn các tài khoản đang đăng nhập trong Chrome | Chrome phải đang mở |
| Canva, Google Drive, Sheets, Notion, Slack, Asana, monday | có trong danh sách kết nối của Claude | xem mô tả khi nối | chưa thử |

Phần Trello lấy từ bản lưu ngày 30/9/2026 của trang chính thức; bình luận và file đính kèm khi đó ghi là "sắp có", nên kiểm lại khi nối.

## Nối thế nào
1. Mở phần **Connectors** trong Claude, tìm tên ứng dụng, bấm kết nối, đăng nhập và đồng ý quyền.
2. Không thấy Trello: thêm kết nối tuỳ chỉnh với địa chỉ `https://mcp.trello.com/v1`. Chọn đúng workspace.
3. Shopify: kết nối bằng tài khoản có quyền vào cửa hàng. Mặc định chỉ đọc; **cứ để chỉ đọc**, tới lúc cần sửa mới cấp quyền ghi.
4. Tài khoản công ty: có thể quản trị viên phải thêm kết nối cho cả tổ chức trước.
5. Nói với Claude "kiểm kết nối" để thử từng cái.

Dùng Gemini, Codex, Cursor: `docs/dung-voi-nhieu-agent.md`.

## Dùng đường nào cho việc nào

| Việc | Đường nên dùng |
|---|---|
| Vẽ khối web, sửa màn | Figma |
| Tạo thẻ, chuyển cột, thêm checklist | Trello |
| Đọc hoặc viết bình luận Trello, tải file đính kèm | trình duyệt |
| Sửa tên, mô tả, ảnh vài chục sản phẩm | Shopify, theo lô 10–20, đọc lại từng lô |
| Sửa cùng một cột cho hàng trăm sản phẩm | file CSV của Shopify, thử 2–3 dòng trước |
| Trang quản trị không có kết nối | trình duyệt |

## Ổ chung (NAS): dùng hai thư mục
Một cuộc trò chuyện trong tab Code của app Claude mở được nhiều thư mục.

1. Để workspace này ở **ổ máy của bạn** và mở nó trước. Đừng đặt nó lên ổ chung.
2. Ổ chung phải có **chữ ổ đĩa** (ví dụ `Z:`), đừng dùng đường dẫn kiểu `\\ten-may\thu-muc`. Chưa có thì mở File Explorer, chuột phải
   **This PC → Map network drive**.
3. Trong cuộc trò chuyện: **+ → Add folder**, chọn đúng thư mục dùng hằng ngày, đừng thêm cả ổ.
4. Nói: "Ổ Z chỉ để đọc."

| Thứ | Nằm ở đâu | Đồng nghiệp mở ổ chung có thấy không |
|---|---|---|
| Quy trình đã dạy, mẫu, gu, ghi chú | trong workspace, trên máy bạn | không |
| Lịch sử trò chuyện | trong hồ sơ người dùng Windows của bạn | không |
| Kết quả | `source_output/` trong workspace | chỉ khi bạn đồng ý chép lên |

Ba điều cần biết:
- "Chỉ đọc" ở đây là luật bằng chữ. Muốn chắc hơn thì xin người quản lý ổ chung cấp quyền **chỉ xem** cho tài khoản của bạn.
- Người dùng chung tài khoản Windows, hoặc bộ phận quản lý máy và tài khoản Claude của công ty, vẫn có thể xem được.
- Claude có thể hỏi quyền khi đọc ổ mạng. Tài liệu chưa nói rõ app chạy với ổ mạng tới đâu và workspace chưa thử, nên thử với một thư mục nhỏ
  trước.

## An toàn
- Luôn hỏi trước khi ghi lên Trello, Shopify. Đọc thì cứ làm.
- Designer tự đăng nhập, tự nhập mã xác thực.
- Giữ giá trị cũ trước khi sửa. Kết nối báo "xong" chưa đủ: đọc lại từng mục.

## Nguồn
- Thêm thư mục trong app Claude: https://code.claude.com/docs/en/desktop ; ổ mạng: https://code.claude.com/docs/en/permissions
- Trello: https://github.com/atlassian/trello-mcp-server
- Shopify: https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools/shopify-connector-for-claude
- Các công cụ AI Shopify hỗ trợ: https://help.shopify.com/en/manual/ai-powered-tools/connecting-ai-tools
- Giới hạn Figma: https://developers.figma.com/docs/figma-mcp-server/rate-limits-access/
