# Quy trình — chọn đường ngắn nhất mà vẫn an toàn (luôn nạp)

**Nguyên tắc: ra thứ nhìn thấy được trước, hỏi sau.** Designer nói một câu, agent tự chọn đường, tự lo file. Đừng bắt designer biết tên
skill, tên bước hay tên file.

## Hai đường
| | **Đường nhanh** (mặc định) | **Đường đầy đủ** |
|---|---|---|
| Dùng cho | một khối hoặc một trang web, một ấn phẩm nháp, sửa một màn, nhận ảnh, sửa theo góp ý | lô ấn phẩm đem in, website nhiều trang, tính năng mới giao dev, tài liệu đào tạo, nghiên cứu người dùng |
| Ghi chép | một file `viec.md` | bốn file trong `.ai/work/_template/` |
| Designer phải quyết | **chọn hướng** và **duyệt bản cuối** | các chỗ dừng trong `.agents/quy-trinh/day-du.md` |
| Skill | `lam-nhanh`, `khoi-web`, `gop-y`, `nhan-tai-nguyen` | như bảng trong `.agents/quy-trinh/day-du.md` |

Đồng bộ dữ liệu trên Trello, Shopify và các trang quản trị có đường riêng: skill `dong-bo-du-lieu`.

**Chuyển từ nhanh sang đầy đủ** khi: đem đi in, giao cho dev dựng, vẽ mới từ bốn màn trở lên (sửa cùng một thứ trên nhiều khung vẫn là đường nhanh), hoặc cần người ngoài team duyệt. Báo designer một
câu, chép nội dung `viec.md` sang bốn file mẫu, rồi đi tiếp từ bước phù hợp. Không làm lại từ đầu.

## Đường nhanh, bốn nhịp
1. **Hiểu**: đọc câu của designer, gói dự án và `.ai/ket-noi.md` (chưa có thì bỏ qua). Mở file skill khớp với câu đó
   trước khi làm, dù designer không gọi tên. Nói lại ý mình hiểu trong một dòng để designer kịp sửa; thiếu gì thì tự chọn mặc định và nói luôn ở đó. Chỉ hỏi
   khi đoán sai sẽ phải làm lại từ đầu; hỏi **một lần, tối đa ba câu**, câu nào cũng có sẵn đáp án đề xuất.
2. **Ra hình**: làm bản đầu tiên ngay, **ngoài Figma** (`lam-nhanh` mục 5): lượt gọi Figma có hạn, để dành cho bản đã chọn. Câu quá ngắn để biết kiểu, hoặc chỗ thật sự có hai cách, thì cho xem hai hướng khác hẳn
   nhau bằng hình, đừng tả bằng chữ.
3. **Sửa**: theo lời designer. Mỗi lần sửa chỉ đụng phần được nhắc tới. Sau ba vòng chưa ưng thì dừng, hỏi lại điều gì đang sai.
4. **Chốt**: tự soát theo danh sách ngắn của skill, đưa link, ghi `viec.md`. Designer nói "chốt" mới ghi là đã chốt.

## Luôn đúng, ở cả hai đường
- Không có bằng chứng (link khung, ảnh chụp, kết quả đọc lại) thì chưa nói "xong".
- Không bịa giá, ngày giờ, địa chỉ, lời khách hàng. Thiếu thì để `[CẦN NỘI DUNG]` ngay trên thiết kế và nhắc lại khi báo.
- Ghi ra ngoài (Trello, Shopify, bình luận Figma, gửi người khác): hỏi trước, theo `.agents/rules/04-muc-tu-chu.md`.
- Trước khi làm lại một thao tác ghi bị ngắt, đọc lại trạng thái: có thể nó đã xong.
- Cách vừa hỏng thì đừng lặp lại y nguyên. Tối đa ba lần cho một chỗ, rồi báo.
- Lịch sử chat không phải trí nhớ: cập nhật file của việc trước khi dừng.
- Không tự cài hay tải skill mới; đề xuất kèm link và lý do.
