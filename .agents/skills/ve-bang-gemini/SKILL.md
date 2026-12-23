---
name: ve-bang-gemini
description: Claude lên ý và viết câu lệnh, Gemini hoặc Google AI Studio vẽ ảnh, Claude xem ảnh, soát lỗi, viết câu sửa, rồi ghép chữ và icon vào thiết kế. Dùng khi designer nói "vẽ bằng Gemini", "cho Gemini vẽ", "dùng AI Studio", "Nano Banana", "Claude chỉ đạo Gemini", hoặc khi cần ảnh AI mà designer quen dùng Gemini.
argument-hint: '<cần vẽ gì> [ảnh mẫu]'
---

# ve-bang-gemini — Gemini vẽ, agent đang mở workspace chỉ đạo

Dùng khi designer gọi Gemini vẽ, hoặc đã đồng ý để Gemini vẽ. Chọn ai vẽ: `hinh-va-icon` mục 0.

| Ai | Làm gì |
|---|---|
| Claude (hoặc agent đang mở workspace) | hiểu ý, chọn bố cục và ánh sáng, viết câu lệnh, soát ảnh, viết câu sửa, ghép chữ, logo, icon |
| Gemini / AI Studio | vẽ ảnh |
| Designer | chọn hình, và quyết ảnh mẫu nào được gửi đi |

## 1. Chọn đường
| | **Dán tay** (mặc định) | **Tự động** |
|---|---|---|
| Cách chạy | Claude đưa câu lệnh; designer dán vào Gemini hoặc AI Studio, thả ảnh vẽ xong vào chat | Claude gọi thẳng Gemini, ảnh tự về thư mục |
| Cần | tài khoản Google | khoá từ AI Studio **có bật thanh toán**; vẽ ảnh qua khoá không có gói miễn phí |
| Hợp với | vài ảnh, thử ý | cả bộ ảnh, sửa nhiều vòng |

Workspace dùng được **cả hai đường**, đổi qua lại trong một việc cũng được vì đề bài và chỗ để ảnh là một:
- Máy có biến `GEMINI_API_KEY`: đi đường tự động, sau khi xin phép theo 3b.
- Không có: đi đường dán tay luôn, đừng bắt designer lập khoá. Từ ảnh thứ năm trở đi mới gợi ý lập khoá cho đỡ tay.
- Đang tự động mà lỗi: đưa đúng câu lệnh đó để dán tay.
- Bạn **là Gemini** (Gemini CLI mở workspace này): không có công cụ vẽ ảnh thì cũng đi một trong hai đường trên. Nói cho designer hiểu: "Bản Gemini trong cửa sổ này đọc và viết được,
  còn vẽ ảnh thì ở trang Gemini hoặc AI Studio."
- Agent chạy trong terminal, không thả ảnh vào chat được: nhờ designer để ảnh vào `source_input/tai-nguyen/hop-nhan/` rồi nói "xong".

Câu lệnh đầu tiên của mỗi việc: nhắc một câu là có đoạn hướng dẫn dán một lần trong [cho Gemini hiểu cách vẽ](../../../docs/gemini-ve-anh.md).

## 2. Viết câu lệnh
Theo `hinh-va-icon` mục 2 và 3 (nơi chốn, ánh sáng, vai từng hình, chừa chỗ cho chữ). Thêm:
- Nói rõ **tỉ lệ khung** và chỗ để trống. Khổ: 1:1, 3:4, 16:9 là chắc có; tỉ lệ khác thì thử. Khổ thật dẹt hay dài hơn (banner, A3): chọn tỉ lệ gần nhất, dặn trong câu lệnh chừa mép khoảng 10% ở
  cạnh sẽ bị cắt.
- Designer chưa chọn hướng bố cục: viết **một** câu lệnh dùng được cho cả hai hướng. Không viết 2–3 biến thể, trừ khi designer xin.
- **Chữ tiếng Việt, giá, logo không cho Gemini vẽ**, ghép sau bằng lớp thật. Tài liệu không nói nó viết tiếng Việt đúng dấu tới đâu.
- Có ảnh mẫu: nói mỗi ảnh dùng để làm gì ("ảnh 1: giữ đúng hình dáng cái ly; ảnh 2: chỉ lấy ánh sáng").
- Câu lệnh không chứa tên khách, tên dự án chưa công bố.
- Bộ nhiều ảnh: vẽ **một ảnh trước**, designer gật rồi mới vẽ tiếp, đưa ảnh đó làm ảnh mẫu cho các ảnh sau để cùng một không khí.

## 3a. Đường dán tay
1. Đưa **một câu lệnh trong khung để chép**, kèm đúng ba dòng: mở đâu, chọn gì (tỉ lệ, cỡ), tải ảnh cỡ đầy đủ về rồi thả vào đây (terminal: vào hộp nhận). Câu lệnh cũng lưu vào
   `source_output/<VIỆC>/cau-lenh-tao-anh.md`.
2. Chọn chỗ: **Gemini** (gemini.google.com) dễ dùng; **AI Studio** (aistudio.google.com) chỉnh được tỉ lệ, cỡ, model. Ở Việt Nam, ảnh tải từ app Gemini có **dấu mờ
   nhìn thấy được**, chỉ gói Ultra tắt được: hợp để xem ý, còn bản đem dùng thì thử AI Studio và nhìn kỹ góc ảnh. Không xoá hay cắt dấu mờ để giấu.
3. Trong lúc chờ, dựng sẵn bố cục có ô `[ẢNH]` đúng cỡ, ghi "chưa vẽ".
4. Ba dòng này và câu lệnh không tính vào năm dòng của lời đáp. Câu hỏi cuối là điều đang chặn việc, thường là xin ảnh.

## 3b. Đường tự động
1. **Lần đầu**: designer tự lập khoá ở https://aistudio.google.com/apikey, bật thanh toán, đặt cảnh báo chi tiêu; rồi mở **Start → "Edit environment variables for your
   account" → New**, tên `GEMINI_API_KEY`, dán khoá vào đó, tắt hẳn app hoặc cửa sổ terminal đang dùng rồi mở lại. **Không dán khoá vào chat.** Lỡ dán thì khuyên xoá khoá đó, lập khoá mới.
2. Xin phép một câu, có số: "Vẽ <số> ảnh cỡ 2K, khoảng <số × 0,05> USD, gửi câu lệnh và <ảnh mẫu nào> lên Google nhé?" Giá xem ngày 24/12/2026, có thể đổi.
3. Lưu câu lệnh vào một file chữ rồi chạy từ thư mục gốc:

   ```
   powershell -NoProfile -ExecutionPolicy Bypass -File .agents/skills/ve-bang-gemini/ve.ps1 -PromptFile <file> -Out source_input/tai-nguyen/<VIỆC>/<ten>.png -Ratio 3:4 -Size 2K
   ```
   Thêm khi cần: `-Refs a.png,b.png` (tối đa 14 ảnh mẫu), `-Transparent` (nền trong suốt), `-Model gemini-3-pro-image` (kỹ hơn, đắt hơn).
4. Vẽ quá số ảnh đã xin thì hỏi lại. Lỗi quyền hoặc hết tiền: báo designer, chuyển sang đường dán tay. Không in khoá ra màn hình hay ghi vào file nào.

## 4. Soát, sửa, ghép
1. Mở ảnh gốc ra xem: tay, quai, chữ rác, vật méo, chỗ để trống có trống thật không, có dấu mờ không, ánh sáng có khớp cả bộ không.
2. Chưa đạt: viết **câu sửa ngắn chỉ nói một điều** ("giữ nguyên tất cả, chỉ bỏ chiếc ly bên trái"), gửi kèm ảnh vừa vẽ. Tối đa ba vòng cho một ảnh, rồi đổi ý hoặc hỏi.
3. Đạt: ghi sổ nguồn gốc theo `nhan-tai-nguyen` (`anh_ai` = có, model, câu lệnh). Ghép chữ, logo, icon theo `hinh-va-icon` mục 5 và 6. Chưa có Figma: bản xem tạm theo `lam-nhanh` mục 5.
4. Đem in: tính khổ in tối đa từ số điểm ảnh thật, không từ tên cỡ "2K".

## 5. Gửi gì lên Google
- Bản không trả phí (AI Studio dùng trực tiếp, khoá chưa bật thanh toán): Google có thể dùng nội dung để cải thiện sản phẩm và có người xem. **Không gửi ảnh khách, sản phẩm chưa ra mắt,
  card có thông tin thật, file trên ổ chung.** App Gemini: coi như vậy.
- Khoá có trả phí: Google ghi là không dùng để cải thiện sản phẩm. Ảnh khách vẫn phải hỏi designer từng lần.
- Mọi ảnh đều có dấu chìm SynthID cho biết là ảnh AI. Không hứa là "không ai biết".

## Báo
Hình trước. Rồi: ảnh nào do Gemini vẽ, tốn bao nhiêu nếu có, chỗ nào còn cần ảnh thật. Chưa vẽ được thì nói thẳng; không gọi bản phác của agent là "ảnh Gemini".
