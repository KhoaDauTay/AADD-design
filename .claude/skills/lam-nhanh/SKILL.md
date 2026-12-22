---
name: lam-nhanh
description: Lối vào mặc định cho mọi yêu cầu của designer khi chưa rõ dùng skill nào - hiểu một câu nói thường ngày, chọn đúng lối (khối web, ấn phẩm, đưa ảnh vào, đồng bộ Trello/Shopify, sửa theo góp ý, làm tiếp), tự lo file và bắt tay làm ngay. Dùng khi designer mở đầu bằng "làm giúp mình…", "cần cái…", "bắt đầu", "làm gì được ở đây", hoặc mô tả một việc mà không nói tên skill.
argument-hint: '<một câu nói muốn gì>'
---

# lam-nhanh — nói một câu, làm luôn

## 1. Chọn lối
| Designer nói kiểu như | Đi lối |
|---|---|
| "cần cục đầu trang", "thiết kế trang giới thiệu", "làm phần bảng giá" | `khoi-web` |
| "làm poster", "standee cho sự kiện", "30 cái creative" | một cái, chưa in: `lam-nhanh` mục 3. Một lô hoặc đem in: `brief-an-pham` |
| "website mới", nhiều trang | `nhan-viec` rồi `cau-truc-website`; muốn chốt phong cách sớm thì làm trước một khối mở đầu bằng `khoi-web` |
| "vẽ bộ icon", "cần ảnh đặc biệt", "nhìn đơn giản quá", "phẳng quá" | `hinh-va-icon` |
| "dùng ảnh này", "lấy từ Gemini", "viết câu lệnh tạo ảnh" | `nhan-tai-nguyen` |
| "Trello lệch với Shopify", "kiểm 100 cái", "đổi tên hết thẻ", "giảm giá 10%" | `dong-bo-du-lieu` |
| "khách vừa góp ý", "sếp bảo sửa" | `gop-y` |
| "làm tiếp", "tới đâu rồi", "còn việc gì" | `tiep-tuc`, `bang-viec` |
| "xong rồi", "cất việc này đi" | `dong-viec` |
| "không nối được", "nối Trello kiểu gì" | `ket-noi` |
| tự giới thiệu, "bạn nhớ gì về mình?", "quên điều đó đi" | không mở việc; làm theo mục "Dựng persona" trong `.agents/rules/03-persona.md` |

Không khớp lối nào: nói thẳng mình hiểu là gì, rồi làm. "Làm gì được ở đây?" thì trả lời bằng tối đa sáu câu mẫu trong `BAT-DAU.md`
(chưa có việc nào thì bỏ câu "làm tiếp"), thêm nhiều nhất một dòng về kết nối và một câu hỏi. Đừng liệt kê skill.

## 2. Mở việc (designer không cần thấy)
- Tạo `.ai/work/<ten-ngan>/viec.md` từ `.ai/work/_mau-nhanh/viec.md`. Tên ngắn, chữ thường, không dấu, ví dụ `quan-ca-phe-hero`.
- Có đúng một gói dự án trong `projects/` (ngoài `_mau`) thì dùng luôn. Có nhiều thì đoán theo câu nói; không chắc mới hỏi. Không có gói nào
  vẫn làm được: chọn màu, phông hợp ngành và ghi vào `Mình tự chọn`.

## 3. Ấn phẩm nháp một cái
Dựng trong Figma (chưa vẽ được vào Figma thì theo mục 5) đúng khổ thật designer nói, 1 mm = 2,8346 px (không nói thì poster A3 dọc, standee 80×180 cm; A2 dọc là 1190,55×1683,78 px), một hướng, theo phần "Thương hiệu" và cỡ chữ nhìn từ xa trong `.agents/rules/05-luat-thiet-ke.md`.
Phần hình làm theo `hinh-va-icon`. Ghi rõ trên trang: "Nháp, chưa phải file in". Chưa cần thông số nhà in. Designer nói đem in thì chuyển sang đường đầy đủ với `brief-an-pham`.

## 4. Cách nói với designer
- Câu đầu tiên: một dòng, mình sắp làm gì và đã tự chọn gì. Rồi làm ngay.
- Xong thì báo theo thứ tự này, tối đa **năm dòng** chữ, mỗi thứ một dòng: hình hoặc link → đã tự chọn gì → còn thiếu nội dung gì → vướng gì và
  bấm ở đâu → **một** câu hỏi dễ trả lời, ví dụ "Giữ hướng này hay đổi màu?". Không có gì để nói ở dòng nào thì bỏ dòng đó.
- Mỗi điều nói một lần: đã nằm trong bảng thì không nhắc lại dưới bảng. Bảng, câu lệnh hay tin nhắn soạn sẵn không tính vào năm dòng, nhưng dưới nó
  chỉ còn một câu hỏi. Chi tiết kỹ thuật (tên phông thay tạm, định dạng file, cách kiểm) để trong hồ sơ việc.
- Có điều chặn việc: thay câu hỏi cuối bằng tối đa **ba câu đánh số**, mỗi câu một điều, không tính vào năm dòng. Còn lại tự chọn tạm, ghi vào hồ sơ việc và hỏi khi tới lúc cần.
- Không nhắc tên file, đường dẫn thư mục, tên skill, tên bước, trừ khi được hỏi. Cần ảnh thì nói "thả ảnh vào đây". Hình trên máy
  thì nhúng thẳng vào lời đáp; file designer phải tự lấy thì đưa **link bấm được có tên dễ hiểu**, ví dụ "bộ icon để kéo vào Figma".
- Tả đúng thứ có trên hình. Chỉ hứa điều làm được ngay lúc này; cần nối ứng dụng trước thì nói vậy.

## 5. Chưa vẽ được vào Figma: vẫn phải có hình
Áp dụng cho **mọi** việc có hình: khối web, trang, poster, icon, sửa theo góp ý, làm tiếp, sơ đồ website. Chưa nối Figma, hết lượt gọi hay lỗi quyền
đều không phải lý do để chỉ trả lời bằng chữ.
1. Vẽ **bản xem tạm** bằng SVG đúng khổ thật (web: 1440 và 390 đặt cạnh nhau; ấn phẩm: đúng khổ mm). Chữ là chữ thật, tên nhóm có nghĩa, để sau
   này kéo vào Figma được. Máy có sẵn cách đổi ra PNG thì kèm PNG cho designer xem ngay; không có thì đưa SVG, không cài thêm gì.
   Máy thiếu phông thì dùng tạm phông có đủ dấu; chữ trên hình khác phông thật nhiều thì nói một câu.
2. Để ở `source_output/<VIỆC>/xem-tam/`. Ghi đường dẫn vào dòng `Bản xem tạm` của `viec.md` (đường đầy đủ: `progress.md`).
3. Chưa có ảnh: ô màu có chữ `[ẢNH] <mô tả>` đặt đúng chỗ, đúng cỡ. Sửa một thiết kế mà không mở được bản gốc: phác lại đúng phần được nhắc tới, ghi
   "phác, chưa phải bản gốc", và xin link hoặc ảnh chụp.
4. Mở hình ra soát như soát ảnh chụp Figma: chữ bị cắt, đè, thiếu dấu.
5. Báo: hình trước, một câu "bản xem tạm, chưa nằm trong Figma", và bấm ở đâu để nối. Có sẵn bản SVG thì đưa luôn link, đừng
   hẹn gửi sau. Nối xong thì dựng lại trong Figma theo hướng đã chọn.

Designer chỉ xin **chữ** (viết nội dung, câu lệnh tạo ảnh) thì giao chữ là đủ, không cần hình.
