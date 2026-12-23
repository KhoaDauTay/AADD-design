---
name: hinh-va-icon
description: Làm phần hình cho thiết kế để nó giàu, có chất liệu, không phẳng - bộ icon vẽ riêng cùng một hệ nét, ảnh đặc biệt tạo bằng AI theo một bối cảnh ánh sáng chung, minh hoạ vector, hoạ tiết, ghép chữ vào ảnh. Dùng khi designer nói "vẽ icon", "làm bộ icon", "cần ảnh đặc biệt", "ảnh cho đẹp", "minh hoạ", "design đơn giản quá", "nhìn phẳng quá", "thêm chất liệu", và khi khoi-web hay một ấn phẩm nháp cần hình mà chưa có.
argument-hint: '<cần hình gì> cho <thiết kế nào> [link Figma]'
---

# hinh-va-icon — phần hình của thiết kế

Thiết kế nhìn nghèo thường vì ba thứ: hình ghép từ khối đơn giản, mọi thứ nằm cùng một mặt phẳng, và mỗi hình một kiểu. Skill này chữa ba
thứ đó.

## 0. Ai vẽ
**Designer gọi tên ai thì người đó vẽ.** Không tự đổi người, không lấy hình của người này báo là của người kia. Người được gọi chưa vẽ được (chưa có khoá, chưa
đăng nhập) thì nói vậy, đưa cách ngắn nhất để vẽ được, và trong lúc chờ chỉ đưa phác bố cục có ghi "phác".

| Designer nói | Làm |
|---|---|
| "Claude vẽ" | Claude vẽ bằng hình vector (SVG hoặc lớp Figma), không gọi Gemini |
| "Gemini vẽ", "AI Studio", "Nano Banana" | theo `ve-bang-gemini` |
| "cả hai vẽ", "hai đứa thi nhau" | cùng một đề, **cùng số khổ**, mỗi bên một bản, đặt cạnh nhau có ghi tên, designer chọn. Bên nào xong trước đưa trước, ô bên kia để trống ghi "chưa vẽ" |
| "Gemini vẽ nền, Claude ghép chữ" | chia phần như lời, ghép thành một |
| "ai vẽ cũng được", không nói ai | icon, hoạ tiết, sơ đồ, hình phẳng, chữ: Claude. Ảnh như chụp, chất liệu, ánh sáng thật: đề xuất Gemini, hỏi một câu. Nói ra đã chọn ai; agent đang mở tự vẽ thì nói "mình vẽ" |

**Đề bài chung**: từ hai người vẽ trở lên, hoặc có Gemini, thì viết `.ai/work/<VIỆC>/de-bai-hinh.md` (mẫu ở `.ai/work/_mau-nhanh/`). Agent nào mở workspace cũng đọc
file này rồi làm phần mang tên mình. Tên hình có đuôi người vẽ (nhiều cỡ thì thêm cỡ, `am-48_claude_v1.svg`): `nen_gemini_v1.png`, `am-tra_claude_v1.svg`. Không ghi
đè hình của người khác.

**Workspace đang mở bằng agent khác** (Gemini CLI, Codex, Cursor…):
- Việc chung ghi "Claude" trong các skill và trong bảng trên khi designer **không gọi tên ai** (đọc đề, viết câu lệnh, soát, ghép, vẽ icon, vẽ vector) là của agent đang mở.
- Designer gọi đích danh một agent **không đang mở** ("Claude vẽ" trong Gemini CLI): không vẽ thay. Viết phần đó vào đề bài chung, rồi nói một câu: "Mở Claude trong thư mục này, gõ
  'vẽ phần của Claude trong việc <tên>'". Designer muốn nhanh thì đề nghị "hay để mình vẽ luôn?".
- "Gemini vẽ" icon, hình phẳng khi đang mở Gemini CLI: Gemini CLI tự vẽ vector. "Gemini vẽ" một **ảnh** luôn là Gemini hoặc AI Studio, theo `ve-bang-gemini`. Agent có sẵn công cụ vẽ ảnh thật và designer gọi tên nó thì dùng công cụ đó, sau khi được đồng ý.
- Đuôi tên file ghi đúng ai làm: `_gemini` cho ảnh, `_claude`, `_codex`; hình vector do Gemini CLI vẽ là `_gemini-cli`.

Hình tự vẽ bằng vector: không phải ảnh AI, không cần xin phép; dùng thật trong thiết kế thì ghi sổ nguồn gốc `nguon` = tên agent, `anh_ai` = không. Bản đang thử để ở `xem-tam/`, được chọn
mới chép sang `source_input/tai-nguyen/<VIỆC>/`.

## 1. Dùng ảnh AI thì hỏi một lần
Icon và hình vẽ vector không cần hỏi, làm luôn. Ảnh AI cần designer đồng ý (`.agents/rules/04-muc-tu-chu.md`). Hỏi gọn một câu, kèm đề xuất: "Mình viết câu lệnh cho Gemini vẽ khoảng 3 ảnh nhé?" Số ảnh theo cỡ việc: một khối mở đầu cần 2–3 ảnh. Hỏi luôn có ảnh thật không. Designer đã xin ảnh AI trong chính yêu cầu này thì không hỏi lại. Không đồng ý → dùng ảnh của team, vector và icon.

Có ảnh thật (sản phẩm, quán, người) thì **ảnh thật luôn thắng**. Ảnh AI không được thay cho ảnh sản phẩm trên trang bán thật: khách mua
theo ảnh, mà món thật không giống ảnh. Dùng cho bản nháp, không khí, nền, chất liệu, và ghi rõ là ảnh AI.

Trong lúc chờ trả lời vẫn đưa **một hình**: phác bố cục có ô ảnh ghi mô tả, đủ để thấy hướng. Chưa vẽ được vào Figma: theo mục 5 của `lam-nhanh`.

## 2. Một thế giới hình
Viết ba dòng vào `viec.md` (có đề bài chung thì viết ở đó) trước khi tạo hình đầu tiên (chỉ làm icon thì bỏ mục này, sang mục 4):
- **Nơi chốn**: một chỗ có thật trong đời sống của khách, với vật liệu gọi được tên. "Thềm nhà lát gạch bông", không phải "nền hiện đại".
- **Ánh sáng và góc máy**: một câu, chép nguyên vào mọi câu lệnh. Đây là thứ làm cả bộ ảnh trông như chụp cùng một buổi.
- **Màu**: màu của giao diện lấy từ ảnh ra, không chọn riêng. Màu đã chốt hoặc đã có thương hiệu thì ngược lại: giữ màu, chọn ảnh theo màu.

Rồi chia vai cho từng hình. Trang nào cũng cần khác cỡ và khác khoảng cách nhìn:

| Vai | Số lượng | Là gì |
|---|---|---|
| Toàn cảnh | 1 | đặt khách vào nơi chốn; chừa một bề mặt trống có thật để đặt chữ |
| Từng món | mỗi món 1 | cùng góc máy, cùng tỉ lệ, đổi nền hoặc màu gạch để phân biệt |
| Cận cảnh | 1 | một chi tiết làm người ta muốn chạm: nước chảy, thớ gỗ, sợi vải |
| Đổi giờ, đổi tâm trạng | 1 | tối, mưa, trong nhà; cho đoạn cuối hoặc giỏ hàng |
| Kể bằng dấu vết | 0–1 | hết hàng thì là vệt nước còn lại, không phải chữ "Hết" |

## 3. Tạo ảnh
1. Câu lệnh viết bằng tiếng Anh, theo thứ tự: góc máy và loại ảnh → chủ thể và chất liệu → nơi chốn → **chủ thể chiếm bao nhiêu phần khung, nằm
   ở đâu, chỗ nào để trống** → câu ánh sáng chung → "tactile texture, fine film grain" → "No people, no text, no logos".
   Designer cần có người: đổi thành "one fictional adult, natural hands, no other people, no text, no logos".
2. Không xin chữ, số, thước, bảng giá trong ảnh: máy vẽ sai. Những thứ đó vẽ bằng lớp thật đè lên.
3. Không nhắc tên nghệ sĩ, thương hiệu, phim. Không tạo mặt người giống người thật.
4. Tạo bằng Gemini hoặc AI Studio theo `ve-bang-gemini`. Công cụ tạo ảnh của Figma (`generate_image`) tốn tín dụng và có thể cả lượt gọi: chỉ dùng khi designer chọn nó.
5. Khổ điện thoại cần **ảnh mở đầu riêng, khung dọc**. Cắt từ ảnh ngang thì mất chủ thể.
6. Tải ảnh gốc về `source_input/tai-nguyen/<VIỆC>/` ngay (link chỉ sống vài ngày), ghi sổ nguồn gốc theo `nhan-tai-nguyen`: `anh_ai` = có, kèm
   câu lệnh. Đem in thì tính khổ in tối đa: ảnh khoảng 1500 px chỉ in rõ được chừng 13 cm ở 300 dpi.
7. **Mở ảnh gốc ra xem** trước khi dựng: ảnh nhỏ xem trước giấu lỗi. Tìm quai thừa, bàn tay lạ, chữ rác, món này khác món kia. Ghi toạ độ của
   bề mặt sẽ đặt chữ.

## 4. Bộ icon
Icon trong một thiết kế là một họ. Chọn **một** hệ rồi giữ cho cả bộ:

| Điều phải chốt | Ví dụ đã dùng được |
|---|---|
| Lưới | 48×48, chừa mép 4 |
| Nét | 2,5, đầu tròn, góc nối tròn |
| Cỡ 24 | **bản vẽ riêng** trên lưới 24, nét 1,75, không phải bản 48 thu nhỏ: mỗi icon một vật chính, bỏ chi tiết có khe hở dưới 2 px, dấu riêng còn thấy được. Dấu riêng **không che** chỗ giúp nhận ra vật. Bánh xe, bánh răng: tối đa 4 nan, dừng trước tâm |
| Dấu riêng | tiệm dép: mảng màu nhấn lệch xuống phải 3–4 px. **Đừng chép lại**: lấy dấu từ vật liệu của việc này, như nét hở kiểu khắc gỗ, góc gấp kiểu giấy, chấm kiểu in lưới |
| Góc nhìn | tất cả nhìn thẳng, hoặc tất cả nhìn từ trên |

- Vẽ icon bằng SVG; designer chọn rồi mới đưa vào Figma bằng `createNodeFromSvg`, biến thành component tên `icon / <Tên>`, xếp trên một bảng có cả cỡ lớn và cỡ 24.
  Tự vẽ thì cả bộ đều nét và không tốn tín dụng.
- Công cụ tạo vector (`generate_vector_illustration`) hợp với một hình khó hoặc minh hoạ lớn. Tạo từng icon một bằng nó thì dễ lệch nét.
- Chọn hình theo **đồ vật của ngành**: giỏ nhựa đi chợ thay cho xe đẩy siêu thị. Đừng dùng tên lửa, bóng đèn, bắt tay.
- Hai người nhìn hai giây mà đoán khác nhau thì phải có chữ đi kèm. Icon là đồ phụ, không thay chữ.
- Thư viện của team đã có bộ icon thì dùng bộ đó, không vẽ bộ mới. Chưa mở được thư viện để kiểm thì vẽ tiếp và nói ra.
- Designer chỉ cho số lượng: tự chọn theo thứ khách của ngành đó cần bấm vào, nói ra để đổi.
- Chưa vẽ được vào Figma: mỗi icon một file SVG ở cả hai cỡ, và **một bảng xem chung** (cỡ lớn, cỡ 48, cỡ 24 đúng kích thước thật) theo mục 5 của
  `lam-nhanh`. Nối xong mới làm component.

```js
// một icon: mảng màu nằm dưới, nét nằm trên
const svg = `<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
<g fill="#F7BE3B"><path d="M9 23h36l-4 19a3 3 0 0 1-3 2H16a3 3 0 0 1-3-2z"/></g>
<g stroke="#12332A" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
<path d="M5 19h36l-4 19a3 3 0 0 1-3 2H12a3 3 0 0 1-3-2z"/><path d="M13 19c0-9 4-14 10-14s10 5 10 14M17 25v9M23 25v9M29 25v9"/></g></svg>`;
const c = figma.createComponentFromNode(figma.createNodeFromSvg(svg)); c.name = "icon / Giỏ";
```

## 5. Ghép vào thiết kế
- **Chữ thuộc về ảnh**: in lên tấm thảm, viết trên hoá đơn giấy, đặt cạnh thước thật. Tránh phủ một lớp đen mờ lên ảnh rồi đè chữ trắng.
- **Ba lớp sâu**: nền ảnh, vật thể, rồi thứ nằm đè lên mép hai lớp kia (tem giá, nhãn giấy có bóng đổ).
- **Đổi nhịp**: ảnh tràn viền, rồi khoảng lặng một màu, rồi lưới nhiều ô không đều nhau. Không để hai đoạn liền nhau cùng một bố cục.
- Bóng đổ của lớp vẽ cùng hướng với nắng trong ảnh.
- Chế độ hoà `MULTIPLY` làm chữ trông như mực in, nhưng làm chữ tối thêm chìm trong bóng. Đo trước khi giữ.

## 6. Soát
**Bộ icon** (xem ở đúng cỡ 24, không phóng to):
- Nét đều cả bộ, không chạm mép, không có chỗ nào hai nét dính thành một cục.
- Từng icon ở cỡ 24 còn nhận ra vật gì và còn thấy dấu riêng. Không thì vẽ lại, hoặc đổi sang vật dễ nhận hơn,
  trước khi báo. Báo "icon này khó đoán" không thay cho vẽ lại.

**Ảnh và ghép chữ:**
- **Đo tương phản trên điểm ảnh thật**, ở chỗ sáng nhất và chỗ tối nhất dưới chữ: chữ to từ 3:1, chữ thường từ 4,5:1. Nhìn bằng mắt không đủ.
- Chữ chỉ có một màu chạy qua cả bóng lẫn nắng: thử màu kem hoặc trắng trước, chữ tối hay chìm.
- Nhãn, nút, ảnh nhỏ đè lên có che mất vật chính không, ở **cả** khổ điện thoại. Ảnh cùng một món ở các đoạn có khác nhau quá không.
- Che hết chữ đi: còn biết đây là ngành gì không? Không thì phần hình chưa làm được việc.

## 7. Tiết kiệm lượt gọi Figma
Tạo ảnh, vẽ, chụp ảnh màn hình có thể đều bị tính lượt; gói Starter hết rất nhanh. Giữ lại ít nhất **ba lượt cuối** cho: dựng, sửa, chụp lại. Trang có
nhiều ảnh thì ảnh chụp trong lệnh vẽ bị bỏ vì quá nặng: chụp từng đoạn ở tỉ lệ nhỏ, hoặc dùng lệnh chụp trả về đường tải.

## Báo
Hình trước. Rồi: mấy ảnh AI, có tốn tín dụng, ảnh nào cần thay bằng ảnh thật trước khi dùng, điều gì chưa kiểm được.
