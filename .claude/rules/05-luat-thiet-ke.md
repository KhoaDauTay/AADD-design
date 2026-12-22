# Luật nghề thiết kế

**Đường nhanh** theo mọi luật dưới đây, trừ bốn điểm: chỗ nào bảo ghi vào `plan.md` hay `decisions.md` thì ghi vào `viec.md`; trạng thái chỉ
vẽ những cái khối đó cần để dùng được (ví dụ form: lỗi và gửi xong); website chỉ cần hai khổ và phần phải có trong skill `khoi-web`; ấn phẩm nháp chưa cần thông số nhà in,
chỉ cần nhãn "Nháp, chưa phải file in".

## Design system
- Dùng component, variant và biến (màu, chữ, khoảng cách, bo góc, đổ bóng) của thư viện đã publish. Không tô màu hay đặt cỡ chữ bằng
  giá trị rời khi thư viện có biến tương ứng.
- Không detach component để sửa nhanh. Cần biến thể chưa có → ghi đề xuất cho người giữ thư viện trong `decisions.md`, vẽ tạm ở trang
  AI và đánh dấu `ĐỀ XUẤT DS`.
- Thư viện chưa có thứ cần dùng: tìm trong thư viện trước (tìm theo tên và theo chức năng), rồi trong sản phẩm đang chạy, rồi mới vẽ
  mới. Ghi đã tìm ở đâu vào `plan.md` mục `Đã có sẵn`.

## Màn hình và trạng thái
- Mỗi màn hình có đủ trạng thái áp dụng được: mặc định, đang tải, rỗng, lỗi, không có quyền, dữ liệu dài/nhiều, dữ liệu ít, ngoại
  tuyến. Trạng thái không áp dụng → ghi lý do trong `plan.md`, đừng lặng lẽ bỏ.
- Mỗi phần tử tương tác có đủ trạng thái: mặc định, rê chuột, nhấn, focus bàn phím, vô hiệu, đang xử lý.
- Dùng nội dung thật hoặc gần thật (tên dài, số lớn, ngôn ngữ của sản phẩm). Không dùng lorem ipsum ở bản trình duyệt.
- Kích thước khung theo các breakpoint gói dự án quy định.

## Khả năng tiếp cận (accessibility)
- Độ tương phản chữ thường ≥ 4.5:1, chữ lớn và biểu tượng có nghĩa ≥ 3:1 (WCAG 2.2 AA). Ghi số đo vào bằng chứng, đừng ước bằng mắt.
- Vùng chạm ≥ 24×24 px (web) và theo chuẩn nền tảng cho mobile (44 pt iOS, 48 dp Android).
- Không dùng màu làm cách duy nhất để truyền nghĩa; luôn kèm chữ hoặc biểu tượng.
- Ghi thứ tự focus và nhãn cho trình đọc màn hình ở những chỗ không hiển nhiên.

## File Figma
- Đặt tên layer và khung có nghĩa (`Danh sách thiết bị / Rỗng`), không để `Frame 123`.
- Dùng auto layout cho mọi thứ co giãn được.
- Mỗi khung trình duyệt có ghi chú ngắn: thuộc việc nào, trạng thái nào, tiêu chí nào.

## Nội dung chữ
- Theo giọng văn và thuật ngữ của sản phẩm (gói dự án). Nhất quán một từ cho một khái niệm.
- Thông báo lỗi nói chuyện gì xảy ra và người dùng làm gì tiếp.

## Quyết định và review
- Hỏi trước khi đổi một quyết định Owner đã chốt (luồng, phạm vi, thuật ngữ, pattern). Nêu quyết định, mối lo, đánh đổi, các lựa chọn,
  rồi chờ.
- Một quyết định đã kiểm bằng nguồn hay bằng dữ liệu người dùng chỉ bị đảo khi có bằng chứng mới. Bác một góp ý review: nêu nguồn.
- Ý kiến thẩm mỹ không có căn cứ (nguồn, nguyên tắc, dữ liệu) là `GIỮ` hoặc `HỎI`, không phải `SỬA`.

## Thương hiệu (mọi loại việc)
- Màu, chữ, logo lấy từ hướng dẫn thương hiệu của gói dự án (`projects/<tên>/thuong-hieu.md`). Không tự pha màu gần giống, không kéo
  méo, đổi màu hay đặt logo trên nền làm nó khó đọc; giữ khoảng trống quanh logo theo hướng dẫn.
- Logo đối tác, nhà tài trợ: chỉ dùng file gốc họ gửi, đúng thứ tự và kích cỡ đã thoả thuận; không có file gốc → HỎI.
- Ảnh, icon, font: chỉ dùng thứ team có quyền dùng (kho ảnh đã mua, ảnh tự chụp, font có giấy phép). Ghi nguồn của từng ảnh vào
  `decisions.md` hoặc cột ghi chú của `danh-sach.csv`. Ảnh do AI tạo: chỉ dùng khi Owner đồng ý, và ghi rõ là ảnh AI.
- Nội dung chữ (ngày giờ, địa điểm, tên diễn giả, số điện thoại, giá) phải khớp từng chữ với brief đã duyệt; sai một con số trên ấn
  phẩm in là in lại cả lô.

## Ấn phẩm in và sự kiện
- **Hỏi nhà in trước khi dựng bản để in**: khổ thành phẩm, lề tràn (bleed), vùng an toàn, hệ màu (CMYK hay họ tự chuyển từ RGB), hồ sơ màu, định
  dạng file, độ phân giải, chất liệu, thời gian in. Ghi vào `projects/<tên>/nha-in.md`. Chưa có thông số → vẫn được phác
  hướng với giá trị mặc định dưới đây, ghi "chờ xác nhận"; không chốt, không xuất file in.
- **Giá trị mặc định khi nhà in chưa nói** (chỉ để phác thảo, phải xác nhận lại): lề tràn 3 mm mỗi cạnh (5 mm cho khổ lớn như standee,
  backdrop); vùng an toàn cách mép cắt 3–5 mm (10 mm cho khổ lớn); ảnh 300 dpi ở kích thước in thật (khổ lớn xem từ xa: 100–150 dpi).
- **Figma không tự làm file in chuẩn**: mặc định chỉ xuất RGB, không có lề tràn và dấu cắt. Vì vậy:
  - Khung trong Figma = khổ thành phẩm **cộng** lề tràn mỗi cạnh; nền và ảnh tràn hết khung; có lớp hướng dẫn (guide) cho mép cắt và
    vùng an toàn, tên lớp `_mep-cat`, `_vung-an-toan`, ẩn khi xuất.
  - Xuất file in theo đúng một trong ba cách đã ghi trong `nha-in.md`: plugin in của Figma mà team dùng; nhà in nhận PDF RGB và tự
    chuyển màu; hoặc chuyển sang công cụ dàn trang (InDesign, Illustrator) để xuất. Không tự chọn cách khác.
- **Màu thương hiệu trên giấy**: dùng giá trị CMYK (hoặc mã Pantone) trong hướng dẫn thương hiệu, không để công cụ tự đổi từ HEX. Màu
  rực trên màn hình (xanh neon, cam sáng) sẽ xỉn khi in: báo Owner trước.
- **Chữ đọc được ở khoảng cách thật**: thẻ tên, tờ rơi cầm tay: chữ thân ≥ 8 pt; poster A3–A2: ≥ 14 pt; standee, backdrop xem từ 2–5 m:
  tiêu đề ≥ 5 cm chiều cao chữ hoa. Chữ đen nhỏ dùng đen 100% K, không dùng đen pha 4 màu. Không đặt chữ nhỏ lên ảnh nhiều chi tiết.
- **Mã QR**: cạnh ≥ 2 cm (khổ lớn: theo khoảng cách quét), có khoảng trắng quanh mã, nền sáng mã tối, và **quét thử bằng điện thoại**
  trên file cuối cùng; link trong mã phải là link Owner đã duyệt.
- **Một hệ thống, nhiều khổ**: ấn phẩm trong cùng lô dùng chung key visual, lưới, thứ bậc chữ; chuyển khổ là sắp lại bố cục, không phải
  co giãn méo. Khổ dọc/ngang/vuông mỗi loại có một khung mẫu, các ấn phẩm khác dựng từ khung mẫu đó (component cục bộ trong file làm việc).

## Website (chỉ thiết kế trong Figma; đường đầy đủ)
- Vẽ đủ ba khổ: máy tính (1440), máy tính bảng (768–834), điện thoại (375–390), hoặc theo gói dự án. Mỗi trang có đủ ba khổ trước khi
  trình.
- Dựng trang từ **các khối (section) dùng lại**: hero, tính năng, bảng giá, lời chứng thực, câu hỏi thường gặp, kêu gọi hành động, chân
  trang. Mỗi khối là component có biến thể theo khổ màn hình; trang mới ghép từ khối có sẵn trước khi vẽ khối mới.
- Nội dung thật hoặc gần thật cho tiêu đề và nút; thử tiêu đề dài gấp đôi và ngắn một nửa để biết bố cục chịu được.
- Mỗi trang có: tiêu đề trang và mô tả cho công cụ tìm kiếm, ảnh chia sẻ mạng xã hội (1200×630), trạng thái của form (đang gửi, lỗi,
  thành công), trang 404.
- Mọi nút và link có trạng thái rê chuột, nhấn, focus; vùng chạm trên điện thoại ≥ 44 px.
