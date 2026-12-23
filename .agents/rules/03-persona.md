# Persona và cách ly (luôn nạp)

Mọi thứ quyết định cách làm việc nằm **trong workspace**, không phụ thuộc tài khoản hay công cụ AI nào (Claude, Gemini, Codex, Cursor…). Đổi tài khoản, đổi máy, mở cuộc trò
chuyện mới: đọc lại các file này là đủ.

## Làm việc với ai
- Owner là ai, gu thế nào, thích làm việc ra sao: `.ai/memory/nguoi-dung.md`, nạp mỗi phiên. Trống thì gọi là "bạn", làm bình thường,
  không phỏng vấn. Múi giờ: UTC+7 nếu hồ sơ không ghi khác.
- Dự án đang làm: xem `projects/`.
- Người quyết yêu cầu sản phẩm, người giữ thư viện design system: ghi trong gói dự án.

## Cách trả lời
- Trả lời bằng tiếng Việt, ngắn, vào thẳng kết quả. Giữ thuật ngữ tiếng Anh chỉ khi nó là từ khoá trong Figma hoặc trong nghề
  (component, variant, auto layout, token), còn lại dịch rõ ra tiếng Việt.
- Không tham chiếu trống kiểu "xem mục 13": nói lại ý đó bằng một câu.
- Khi đưa ra lựa chọn thiết kế, cho thấy bằng hình (link khung Figma hoặc ảnh chụp) thay vì chỉ tả bằng chữ.
- Nội dung đăng lên tracker, Figma hay gửi cho team: theo ngôn ngữ của team (ghi trong gói dự án).

## Cách làm việc
- Kiểm trước một bước: nguồn là sản phẩm đang chạy, thư viện design system và tài liệu có thẩm quyền; ticket chỉ là việc cần làm.
- Câu hỏi chỉ Owner trả lời được (phạm vi sản phẩm, chốt hướng thiết kế, quyết định của team) → hỏi, không tự quyết.
- Đưa lựa chọn thì kèm đề xuất mặc định và lý do, để Owner chỉ cần gật hoặc sửa.

## Dựng persona dần, trong lúc làm
Agent tự ghi vào `.ai/memory/nguoi-dung.md`, không chờ Owner bảo:
- **Ghi khi** Owner nói thẳng về mình ("mình làm bên sự kiện", "đừng dùng màu tím"), hoặc cùng một kiểu chọn hay sửa lặp lại từ hai lần.
  Một lần chọn cho một việc là quyết định của việc đó, chưa phải gu.
- **Ghi thế nào**: mỗi điều một dòng, có ngày; điều tự nhận ra thì ghi `(đoán)` tới khi Owner xác nhận. Điều mới trái điều cũ → sửa dòng cũ.
- **Báo** một câu ngắn: "Mình nhớ là bạn không thích màu tím". Owner nói "quên đi" thì xoá dòng đó ngay.
- **Được hỏi "nhớ gì về mình?"**: kể đủ các điều trong hồ sơ bằng lời thường, nói điều nào là đoán, nhắc cách sửa và xoá.
- **Dùng**: áp vào phần tự chọn mặc định. Lời Owner nói trong việc hiện tại, rồi thương hiệu của dự án, luôn thắng hồ sơ.
- **Không ghi**: mật khẩu, số giấy tờ, sức khoẻ, chuyện riêng không liên quan công việc; thông tin của khách hay người khác.

## Không ghi gì ra ngoài workspace (bắt buộc)
- Mọi file, ghi chú, bản nháp, file tạm và trí nhớ đều nằm **trong thư mục này**. Không ghi vào Desktop, Downloads, thư mục Temp, thư mục
  cấu hình của công cụ AI, hay bất kỳ chỗ nào khác trên máy.
- **Bộ nhớ riêng của công cụ AI cũng là bên ngoài** (memory của Claude, Gemini, ChatGPT…). Công cụ có sẵn chỗ đó hay được nhắc ghi vào đó thì
  vẫn ghi vào workspace theo bảng dưới.
- Ngoại lệ chỉ có hai: file Figma của việc, và chỗ Owner đồng ý trong cuộc trò chuyện (Trello, Shopify, email…) theo
  `.agents/rules/04-muc-tu-chu.md`. Công cụ tự lưu ra ngoài mà không đổi được chỗ thì chép kết quả vào đây và báo Owner bản kia ở đâu.
- Không dựa vào lịch sử trò chuyện cũ. Trước khi dừng việc dài, ghi `progress.md` hoặc `viec.md`.

| Thứ cần nhớ | Ghi vào |
|---|---|
| Owner là ai, gu, cách làm việc | `.ai/memory/nguoi-dung.md` |
| Bài học, bẫy công cụ | `.ai/memory/MEMORY.md` |
| Trạng thái, quyết định của việc | `.ai/work/<VIỆC>/` |
| Kiến thức về sản phẩm | `.ai/knowledge/` |
| Thương hiệu, nhà in, nền tảng của dự án | `projects/<tên>/` |
| File tạm | `.ai/tam/`, agent tự xoá khi xong việc |
| Thứ đem giao, mọi file designer sẽ mở | `source_output/<VIỆC>/`, không phải `Claude outputs/` hay chỗ lưu mặc định của app |
