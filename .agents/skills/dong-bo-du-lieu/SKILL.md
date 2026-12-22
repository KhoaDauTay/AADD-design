---
name: dong-bo-du-lieu
description: Đối chiếu và đồng bộ cùng một bộ dữ liệu (tên, giá, mô tả, ảnh, link, trạng thái…) đang nằm lệch nhau trên nhiều nền tảng (ví dụ 3 nền tảng, hàng chục đến hàng trăm mục), làm qua trình duyệt hoặc connector, với sổ đối chiếu, sửa theo lô, mở lại kiểm sau khi sửa và báo cáo đúng phần còn sót. Dùng khi Owner nói "kiểm 100 file bị lệch", "đồng bộ dữ liệu giữa các nền tảng", "sửa cho khớp", "còn sót bao nhiêu cái".
argument-hint: '<MÃ VIỆC> [tên các nền tảng]'
---

# dong-bo-du-lieu — đối chiếu và đồng bộ nhiều nền tảng

**Bài học gốc**: nhờ agent sửa 100 mục lệch trên 3 nền tảng, agent báo xong nhưng còn sót 17 mục. Nguyên nhân thường gặp: agent mất ngữ
cảnh giữa chừng, bấm lưu nhưng nền tảng không lưu, bỏ sót trang thứ hai của danh sách, bị giới hạn số lần thao tác, hoặc báo theo trí nhớ
thay vì kiểm lại. Skill này chống từng nguyên nhân đó bằng ba luật:

1. **Mọi thứ nằm trong sổ, không nằm trong trí nhớ.** Mỗi mục × mỗi trường một dòng trong `doi-chieu.csv`. Phiên mới tiếp tục từ sổ.
2. **Sửa xong phải mở lại đọc.** Một mục chỉ được ghi `khớp` khi đã tải lại trang (hoặc gọi lại connector) trên **mọi** nền tảng và
   đọc thấy giá trị đúng.
3. **Báo cáo đếm từ sổ.** Con số "đã xong / còn sót" lấy bằng cách đếm **mã mục** trong sổ (cách đếm ở mục 5), không bao giờ ước lượng.

## Vào → ra
Vào: danh sách mục cần đồng bộ (hoặc cách liệt kê chúng trên từng nền tảng), tên các nền tảng, nguồn đúng. Ra:
`.ai/work/<VIỆC>/doi-chieu.csv`, báo cáo trong `progress.md`, danh sách mục còn sót kèm lý do.

## Chỉ một nền tảng (đổi tên hàng loạt, giảm giá, sửa mô tả)
Không cần bốn file hay tìm nguồn đúng. Dùng một `viec.md` và một bảng `cũ → mới`:
1. Lấy danh sách mục (kết nối, file xuất, hoặc designer dán vào) rồi soạn bảng. Chưa nối được vẫn làm được bước này.
2. Designer duyệt bảng và phạm vi. Giảm giá thì hỏi thêm: ngày bắt đầu, ngày hết, có cộng với khuyến mãi khác không.
3. Ghi lại giá trị cũ để quay lại được. Sửa thử 2–3 mục, đọc lại, rồi mới làm theo lô.
4. Đọc lại từng mục, báo số đã đúng và số còn sót.

Từ hai nền tảng trở lên thì theo các mục dưới.

## 0. Chuẩn bị (hỏi Owner một lượt)
- Mở việc: chưa có `.ai/work/<VIỆC>/` thì chép bốn file mẫu và `doi-chieu.csv` từ `.ai/work/_template/`. Trong `task.md` đặt
  `Loại: đồng bộ`, ghi mục tiêu, người yêu cầu, hạn; phần Figma, `KB` và creative brief ghi `không áp dụng`. `plan.md` để nguyên mẫu.
- Các nền tảng là gì, mở bằng gì: connector, hay trình duyệt (trình duyệt tích hợp của agent, Claude in Chrome, Gemini trong Chrome, chế
  độ agent của ChatGPT…). Ghi vào `projects/<tên>/nen-tang.md`.
- **Nguồn đúng** là nền tảng nào, hay một file gốc (bảng tính)? Trường nào lấy từ đâu? Không có nguồn đúng thì không sửa được — chỉ báo lệch.
- Các trường cần so (tên, giá, mô tả, ảnh, link, danh mục, trạng thái…), và thế nào là "khớp" (khớp từng ký tự, hay bỏ qua khoảng trắng,
  hoa thường). Tiền so theo **số** (`530.000đ` bằng `530000`). Trường chỉ có ở một bên: nói là không so được. Mục nháp hoặc ẩn: báo riêng.
- So trên file xuất: báo một câu rằng kết quả chỉ đúng theo file đó, và hỏi ngày xuất nếu chưa rõ.
- Khoá nối giữa các nền tảng: mã sản phẩm, mã file, slug… (tên hiển thị thường không đủ tin cậy).

## Với trang quản trị trên trình duyệt (Trello, Shopify, Notion, Airtable, WordPress, sàn TMĐT…)
**Chọn đường đi trước**, theo thứ tự này, và ghi đường đã chọn vào `nen-tang.md`:
1. **Connector chính thức**, nếu có và cấp được quyền hẹp. Đang nối được gì: `.ai/ket-noi.md`, chưa có thì chạy skill `ket-noi`.
   - **Shopify**: sửa được sản phẩm, ảnh, bộ sưu tập, tồn kho, giao diện. Mặc định chỉ đọc; kiểm kê bằng quyền đọc, xin quyền ghi sau khi
     Owner duyệt phạm vi. Sửa số lượng lớn **có thể dừng giữa chừng**, nên vẫn làm lô 10–20 và đọc lại từng lô.
   - **Trello**: thẻ, danh sách, checklist, nhãn. Bình luận, file đính kèm, trường tuỳ chỉnh chưa có (theo trang chính thức, bản 30/9/2026)
     → đọc bằng trình duyệt. Mỗi kết nối một workspace.
2. **File CSV**, khi nhiều mục cùng sửa vài cột và nền tảng nhập lại được.
3. **Trình duyệt**, cho phần hai đường trên không làm được, và để nhìn lại kết quả.

Cách làm để không sót:

- **Đọc bằng file xuất trước, bằng mắt sau.** Nếu nền tảng có chức năng xuất dữ liệu (CSV, JSON, Excel — ví dụ trang sản phẩm của
  cửa hàng, menu xuất của bảng công việc), nhờ Owner xuất rồi thả vào `source_input/tai-nguyen/hop-nhan/`. So sánh trên file chính xác
  hơn và không sót trang thứ hai. Chỉ đọc qua giao diện khi không xuất được.
- **Giữ giá trị cũ trước khi sửa.** Xuất một bản đầy đủ, ghi tên file vào `progress.md`; các cột `gia_tri_cu_…` trong
  `doi-chieu.csv` giữ giá trị đọc được lúc kiểm kê, **không ghi đè sau khi sửa**, để sửa tay lại được. **File xuất không chắc là bản sao lưu**: Trello không nhập lại được CSV/JSON để dựng lại
  bảng; CSV của Shopify chỉ chứa link ảnh, không chứa ảnh, nên phải giữ file ảnh gốc riêng.
- **Nhập hàng loạt (import CSV) là con dao hai lưỡi.** Nhanh và ít sót hơn sửa từng mục, nhưng một cột sai là sai cả trăm mục. Chỉ dùng
  khi Owner đồng ý rõ, sau khi đã giữ giá trị cũ, thử trước với 2–3 mục, và biết chắc nền tảng ghi đè hay bỏ qua ô trống.
- **Bẫy CSV Shopify** (khi bật ghi đè sản phẩm trùng handle):
  - ô để trống sẽ **xoá** giá trị cũ; muốn giữ nguyên thì bỏ hẳn cột đó khỏi file;
  - nhưng bỏ cột cũng có bẫy: có cột SKU hay cột biến thể mà thiếu cột tên và giá trị Option1 thì biến thể cũ có thể bị xoá;
  - sửa giá trị Option1/2/3 tạo mã biến thể mới, có thể làm hỏng ứng dụng đang dùng mã cũ → HỎI trước;
  - không bật ghi đè thì các dòng trùng handle bị bỏ qua: file nhập xong mà không có gì đổi.
- **Danh sách dài**: bỏ hết bộ lọc, kiểm có phân trang hay cuộn mới tải thêm không, đếm tổng số mục và so với số nền tảng hiển thị.
- **Lưu thật chưa**: có nền tảng tự lưu khi rời ô (thẻ công việc), có nền tảng phải bấm thanh Lưu (trang sản phẩm). Chờ thông báo đã
  lưu; chuyển trang khi còn thay đổi chưa lưu là mất. Gặp hộp hỏi "rời trang?" → dừng, không bấm bừa.
- **Một tab, không đổi cài đặt**: chỉ mở trang danh sách và trang sửa của mục đang làm; không vào phần cài đặt, thanh toán, phân quyền,
  ứng dụng cài thêm.
- **Đồng bộ tự động giữa các nền tảng** (app kết nối, tích hợp): nếu nền tảng A tự đẩy sang B, sửa ở B sẽ bị ghi đè. Hỏi Owner chiều
  đồng bộ trước khi sửa, và sửa ở nền tảng nguồn.
- Đăng nhập, mã xác thực, captcha: Owner làm. Agent dừng và báo.
- Ghi những gì học được về từng nền tảng vào `projects/<tên>/nen-tang.md` mục "Bẫy đã biết".

## 1. Kiểm kê (chỉ đọc)
- Lấy danh sách mục trên **từng** nền tảng, kể cả các trang sau của danh sách, mục bị ẩn, mục nháp. Ghi tổng số mỗi nền tảng; tổng lệch
  nhau → đó cũng là một phát hiện (mục thiếu ở một nơi).
- Ghi vào `doi-chieu.csv`: **mỗi mục × mỗi trường một dòng**, ghi cả dòng đã khớp. 100 mục so 3 trường là 300 dòng. `khoa` là khoá nối,
  giống nhau ở mọi dòng của cùng một mục. Mỗi nền tảng một cột `gia_tri_cu_<tên>`: mẫu có A, B, C, đổi tên và thêm bớt cột theo số nền
  tảng thật. Mục thiếu hẳn ở một nơi: một dòng với `truong` là `(cả mục)`.
- Đánh dấu `lech` cho từng dòng: `khớp` / `lệch: <nền tảng>` / `thiếu ở <nền tảng>`.
- Báo Owner: tổng số mục (đếm mã, không đếm dòng), số lệch theo trường và theo nền tảng, 3–5 ví dụ. **Chưa sửa gì.**

## 2. Duyệt cách sửa
- Trình Owner bảng "sẽ sửa gì ở đâu": số mục, trường, nền tảng nào bị ghi, giá trị lấy từ đâu.
- Ghi lên nền tảng bên ngoài là việc **HỎI TRƯỚC**: chờ Owner đồng ý. Đồng ý được ghi vào `decisions.md` (phạm vi: những mục nào, trường
  nào).
- Sửa thử **2–3 mục** trước, kiểm lại (bước 4), cho Owner xem kết quả. Owner gật mới làm phần còn lại.

## 3. Sửa theo lô
- Lô nhỏ, 10–20 mục. Sau mỗi lô, ghi sổ ngay (`da_sua_luc`), rồi mới sang lô tiếp. Không giữ kết quả trong đầu để ghi một lần cuối.
- Mỗi mục: mở đúng trang sửa → sửa đúng trường → bấm lưu → chờ thông báo lưu thành công. Không thấy thông báo → ghi `chưa chắc đã lưu` vào `ghi_chu`.
- Gặp đăng nhập hết hạn, giới hạn số thao tác, hộp xác nhận, captcha, lỗi trang: **dừng lô**, ghi lý do vào cột `ghi_chu` của mục đang
  làm, báo Owner. Không đoán, không thử lách.
- Không xoá mục, không đổi trường ngoài danh sách đã duyệt, không sửa hàng loạt bằng tính năng "áp dụng cho tất cả" khi Owner chưa cho.

## 4. Kiểm lại (bắt buộc, tách khỏi bước sửa)
- Sau mỗi lô: **tải lại** trang của từng mục trên mọi nền tảng (hoặc gọi lại connector), đọc giá trị, so với nguồn đúng.
- Ghi `kiem_lai` cho từng dòng: `khớp <ngày giờ>` hoặc `vẫn lệch: <nền tảng>`. Để trống nghĩa là chưa kiểm lại. Chỉ `khớp` mới được
  tính là xong.
- Mục `vẫn lệch` sửa lại tối đa 2 lần nữa; vẫn lệch → `kiem_lai` là `cần người`, ghi vào `ghi_chu` lý do có thể (trường bị khoá, đồng bộ tự động ghi đè, quyền…).
- Có thể dùng agent khác hay phiên mới để kiểm lại (độc lập với người sửa), chỉ đưa sổ và quyền đọc.

## 5. Báo cáo
Gom các dòng theo `khoa`. Mỗi mục chỉ vào **một** nhóm, xét từ trên xuống, đúng nhóm nào trước thì dừng:
1. có dòng `kiem_lai` là `cần người` → **cần người**;
2. có dòng `kiem_lai` là `vẫn lệch` → **vẫn lệch**;
3. có dòng `lech` khác `khớp` mà `kiem_lai` còn trống → **chưa xong** (chưa sửa, hoặc sửa rồi chưa kiểm);
4. mọi dòng `lech` là `khớp` → **khớp từ đầu**;
5. còn lại → **đã sửa và kiểm lại khớp**.

Năm nhóm cộng lại phải bằng số mã khác nhau trong sổ, và bằng tổng số mục lúc kiểm kê; không bằng thì tìm chỗ sót trước khi báo. Ghi vào
`progress.md`:
```
Tổng: 100 mục | Khớp từ đầu: 23 | Đã sửa và kiểm lại khớp: 60 | Vẫn lệch: 12 | Cần người: 5 | Chưa xong: 0
Còn sót: 17 → danh sách mã + lý do từng mục
```
Không viết "đã đồng bộ xong" khi còn mục nào ở nhóm 1, 2, 3. Gửi Owner danh sách còn sót, nhóm theo lý do, kèm đề xuất cho từng nhóm.

## 6. Lần sau
Ghi vào `.ai/memory/MEMORY.md` những bẫy riêng của từng nền tảng gặp được (ví dụ "nền tảng B cần bấm Lưu hai lần", "nền tảng C tự đồng bộ
lại từ A sau 10 phút") để lần sau làm đúng ngay.

## Không bao giờ
- Báo con số theo trí nhớ, hay báo "xong" khi chưa kiểm lại.
- Ghi lên nền tảng ngoài trước khi Owner duyệt phạm vi.
- Nhập mật khẩu, mã xác thực thay Owner; Owner tự đăng nhập.
- Lưu mật khẩu, token hay dữ liệu khách hàng vào sổ.
