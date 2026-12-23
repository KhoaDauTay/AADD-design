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
| "dùng ảnh này", "lấy file từ Drive", "ảnh Gemini vẽ xong đây" | `nhan-tai-nguyen` |
| "Trello lệch với Shopify", "kiểm 100 cái", "đổi tên hết thẻ", "giảm giá 10%" | `dong-bo-du-lieu` |
| "dạy bạn quy trình", "xử lý mấy card này", "làm theo công thức", "đóng gói cho Claude máy khác" | `day-quy-trinh` |
| "Gemini vẽ", "dùng AI Studio", "Claude vẽ", "hai đứa cùng vẽ" | gọi ai người đó vẽ: `hinh-va-icon` mục 0; phần của Gemini theo `ve-bang-gemini` |
| "khách vừa góp ý", "sếp bảo sửa", "sửa thiết kế trên T06", "thay toàn bộ nút" | `gop-y` |
| "làm tiếp", "tới đâu rồi", "còn việc gì" | `tiep-tuc`, `bang-viec` |
| "xong rồi", "cất việc này đi" | `dong-viec` |
| "không nối được", "nối Trello kiểu gì" | `ket-noi` |
| tự giới thiệu, "bạn nhớ gì về mình?", "quên điều đó đi" | không mở việc; làm theo mục "Dựng persona" trong `.agents/rules/03-persona.md` |

Chọn xong thì **mở đọc file skill đó rồi mới làm**. Trước khi chọn, xem `projects/*/quy-trinh/`: món được giao thuộc một quy trình đã dạy thì đi
`day-quy-trinh`.

Không khớp lối nào: nói thẳng mình hiểu là gì, rồi làm. "Làm gì được ở đây?" thì trả lời bằng tối đa sáu câu mẫu trong `BAT-DAU.md`
(chưa có việc nào thì bỏ câu "làm tiếp"), thêm nhiều nhất một dòng về kết nối và một câu hỏi. Đừng liệt kê skill.

### Câu ngắn, dễ hiểu lệch
- Câu đầu tiên nói lại ý bằng lời cụ thể: "Mình hiểu là: poster A3, cho khách trẻ, để khoe món mới, kiểu tươi sáng. Sai chỗ nào nhắn mình." Rồi
  làm luôn, không chờ.
- Câu **chỉ nói tên món**, không rõ cho ai hay kiểu nào ("làm poster quán trà"): phác nhanh **hai hướng khác hẳn nhau** (khác bố cục và không
  khí, không chỉ đổi màu), đặt cạnh nhau, mỗi hướng một câu "hợp khi…". Designer chọn rồi mới làm kỹ một hướng.
- Khối web đã rõ ngành và khách phải làm gì, hoặc chỉ xin icon: một hướng là đủ.
- Đã có hướng, ảnh mẫu, hồ sơ gu hay thương hiệu đủ rõ thì làm một hướng thôi.
- Designer nói "không phải ý mình": hỏi đúng một câu "lệch ở nội dung, kiểu dáng hay cách dùng?", sửa dòng `Mình hiểu là` trong `viec.md`, rồi
  mới sửa hình.

## 2. Mở việc (designer không cần thấy)
- Tạo `.ai/work/<ten-ngan>/viec.md` từ `.ai/work/_mau-nhanh/viec.md`. Tên ngắn, chữ thường, không dấu, ví dụ `quan-ca-phe-hero`.
- Có đúng một gói dự án trong `projects/` (ngoài `_mau`) thì dùng luôn. Có nhiều thì đoán theo câu nói; không chắc mới hỏi. Không có gói nào
  vẫn làm được: chọn màu, phông hợp ngành và ghi vào `Mình tự chọn`.

## 3. Ấn phẩm nháp một cái
Phác ngoài Figma theo mục 5, đúng khổ thật designer nói, 1 mm = 2,8346 px (không nói thì poster A3 dọc, standee 80×180 cm; A2 dọc là 1190,55×1683,78 px), một hướng (câu quá ngắn: hai hướng, xem mục 1), theo phần "Thương hiệu" và cỡ chữ nhìn từ xa trong `.agents/rules/05-luat-thiet-ke.md`.
Phần hình làm theo `hinh-va-icon`. Ghi rõ trên trang: "Nháp, chưa phải file in". Chưa cần thông số nhà in. Designer nói đem in thì chuyển sang đường đầy đủ với `brief-an-pham`.

## 4. Cách nói với designer
- Câu đầu tiên: một dòng "Mình hiểu là…", kèm điều đã tự chọn. Rồi làm ngay.
- Xong thì báo theo thứ tự này, tối đa **năm dòng** chữ, mỗi thứ một dòng: hình hoặc link → đã tự chọn gì → còn thiếu nội dung gì → vướng gì và
  bấm ở đâu → **một** câu hỏi dễ trả lời, ví dụ "Giữ hướng này hay đổi màu?". Không có gì để nói ở dòng nào thì bỏ dòng đó.
- Mỗi điều nói một lần: đã nằm trong bảng thì không nhắc lại dưới bảng. Bảng, câu lệnh hay tin nhắn soạn sẵn không tính vào năm dòng, nhưng dưới nó
  chỉ còn một câu hỏi. Có nhiều điều muốn hỏi thì hỏi điều đang chặn bước kế tiếp, điều kia nói thành câu kể. Chi tiết kỹ thuật (tên phông thay tạm, định dạng file, cách kiểm) để trong hồ sơ việc.
- Có điều chặn việc: thay câu hỏi cuối bằng tối đa **ba câu đánh số**, mỗi câu một điều, không tính vào năm dòng. Còn lại tự chọn tạm, ghi vào hồ sơ việc và hỏi khi tới lúc cần.
- Không nhắc tên file, đường dẫn thư mục, tên skill, tên bước, trừ khi được hỏi. Cần ảnh thì nói "thả ảnh vào đây". Hình trên máy
  thì nhúng thẳng vào lời đáp; file designer phải tự lấy thì đưa **link bấm được có tên dễ hiểu**, ví dụ "bộ icon để kéo vào Figma".
- Tả đúng thứ có trên hình. Chỉ hứa điều làm được ngay lúc này; cần nối ứng dụng trước thì nói vậy.

## 5. Nháp ngoài Figma trước, vào Figma sau
Lượt gọi Figma ít và tốn. Mặc định:

| Chặng | Ở đâu | Lượt Figma |
|---|---|---|
| Phác hướng, sửa qua lại, icon, chữ | bản xem tạm (SVG, PNG) trong workspace | 0 |
| Ảnh | theo `hinh-va-icon` mục 0; ưu tiên Gemini hoặc AI Studio hơn công cụ tạo ảnh của Figma | 0 |
| Designer nói "chọn cái này", "đưa vào Figma" | dựng một lần, đủ khổ, chụp ngay trong lệnh đó | khoảng 2–4, tính cả tạo file |

- Nhiều agent cùng làm thì ai cũng vẽ nháp được, theo đề bài chung; **chỉ một agent ghi vào Figma**, ở chặng cuối.
- Trước khi vào Figma, gom cho đủ: ảnh, chữ, các chỗ cần sửa. Còn thiếu ảnh thì nói "vào Figma bây giờ thì thay ảnh sau tốn thêm lượt", để designer quyết. Vào rồi thì báo còn khoảng mấy lượt.
- "Chọn cái này" là chọn hướng; designer nói "chốt" mới là chốt.
- Dựng bằng lớp thật (chữ, auto layout, component), không dán cả tấm ảnh nháp vào. Designer tự kéo file SVG vào Figma thì không tốn lượt nào, nhưng không có auto layout.
- Vào Figma ngay từ đầu chỉ khi: designer bảo "vẽ thẳng vào Figma", phải dùng component của thư viện team, hoặc sửa một khung đã nằm trong Figma.

Áp dụng cho **mọi** việc có hình: khối web, trang, poster, icon, sửa theo góp ý, làm tiếp, sơ đồ website. Chưa nối Figma, hết lượt gọi hay lỗi quyền
đều không phải lý do để chỉ trả lời bằng chữ.
1. Vẽ **bản xem tạm** bằng SVG đúng khổ thật (web: 1440 và 390 đặt cạnh nhau; ấn phẩm: đúng khổ mm). Chữ là chữ thật, tên nhóm có nghĩa, để sau
   này kéo vào Figma được. Máy có sẵn cách đổi ra PNG thì kèm PNG cho designer xem ngay; không có thì đưa SVG, không cài thêm gì.
   Máy thiếu phông thì dùng tạm phông có đủ dấu; chữ trên hình khác phông thật nhiều thì nói một câu.
2. Để ở `source_output/<VIỆC>/xem-tam/`, mỗi lần sửa một bản mới `_v2`, `_v3`, không ghi đè. Ghi đường dẫn vào dòng `Bản xem tạm` của `viec.md` (đường đầy đủ: `progress.md`).
3. Chưa có ảnh: ô nhỏ thì để ô màu có chữ `[ẢNH] <mô tả>`. Ô chiếm từ một phần tư khung trở lên thì **vẽ hình vector tạm đúng chủ thể**, có lớp trước lớp sau, ghi `hình tạm`; đừng để cả
   mảng trống. Phần đã giao đích danh cho người khác vẽ thì chỉ phác khối, ghi "chưa vẽ". Sửa một thiết kế mà không mở được bản gốc: phác lại đúng phần được nhắc tới, ghi
   "phác, chưa phải bản gốc", và xin link hoặc ảnh chụp.
4. Mở hình ra soát như soát ảnh chụp Figma: chữ bị cắt, đè, thiếu dấu.
5. Báo: hình trước, một câu "bản xem tạm, chưa nằm trong Figma", và hỏi có đưa vào Figma không; chưa nối thì chỉ chỗ bấm để nối. Có sẵn bản SVG thì đưa luôn link, đừng
   hẹn gửi sau. Designer chọn rồi mới dựng trong Figma.

Designer chỉ xin **chữ** (viết nội dung, câu lệnh tạo ảnh) thì giao chữ là đủ, không cần hình.
