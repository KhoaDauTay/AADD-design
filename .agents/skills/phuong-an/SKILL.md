---
name: phuong-an
description: Bước 3. Viết phương án thiết kế cho một việc đã rõ yêu cầu - người dùng và tình huống, luồng, danh sách màn hình và trạng thái, thứ dùng lại từ design system, cách kiểm từng tiêu chí, các hướng đã cân nhắc - rồi trình Owner duyệt. Cũng dùng khi yêu cầu còn mơ hồ cần làm rõ, hoặc khi cần thách thức một hướng thiết kế trước khi vẽ.
argument-hint: '<VIỆC | chủ đề>'
---

# phuong-an — viết phương án, xin duyệt

## Vào → ra
Vào: `task.md` đã qua cổng phương án, trang kiến thức liên quan. Ra: `plan.md` được Owner duyệt, `decisions.md`. Chưa vẽ ở bước này
(phác thảo nhanh để minh hoạ hướng đi thì được, trong trang AI, ghi rõ là phác thảo).

## Các bước
1. Kiểm **cổng phương án** (danh sách trong `.agents/quy-trinh/day-du.md`). Đỏ → quay lại bước nhận việc; không lập phương án trên
   yêu cầu chưa rõ.
2. Viết **người dùng và tình huống**: ai, đang làm gì, vì sao cần, trong điều kiện nào (thiết bị, mức thành thạo, áp lực thời gian).
   Dẫn nguồn (nghiên cứu, PO, dữ liệu dùng). Không có nguồn → ghi là giả định, đưa vào `Câu hỏi mở` nếu nó quan trọng.
3. Viết **bất biến**: điều không được sai (ví dụ: người dùng không bao giờ mất dữ liệu đang nhập; hành động xoá luôn có xác nhận).
4. **Đã có sẵn chưa** — trước khi nghĩ cách mới:
   - thư viện design system và sản phẩm đang chạy: pattern nào giải quyết được;
   - `source_input/references/` và skill `tra-cuu`: pattern phổ biến, hướng dẫn nền tảng (Material, Apple HIG), sản phẩm tương tự.
     Tra bằng từ khoá chung, không gửi tên dự án hay dữ liệu ra ngoài.
   Ghi vào mục `Đã có sẵn`: tìm thấy gì, dùng lại gì, vì sao phần còn lại phải mới. Không tìm thấy → nói đã tìm ở đâu.
5. Khi có lựa chọn thật, nghĩ ít nhất hai hướng. Chọn một, ghi vì sao hướng kia thua. Không có lựa chọn thật → đừng bịa thêm.
6. Điền `plan.md`:
   - `Luồng`: các bước người dùng đi, kể cả nhánh lỗi và nhánh huỷ.
   - `Màn hình và trạng thái`: mỗi màn hình, các trạng thái cần vẽ (bảng trạng thái trong `.agents/rules/05-luat-thiet-ke.md`), trạng thái
     nào không áp dụng và vì sao.
   - `Thành phần`: component và biến dùng lại; thứ cần đề xuất mới cho design system.
   - `Kiểm chứng`: **mọi tiêu chí** có cách kiểm — nhìn khung nào, đo gì (tương phản, vùng chạm), thử prototype với ai. Không cần →
     ghi `không áp dụng: <lý do>`.
   - Việc ảnh hưởng thứ dev đã dựng: ghi rõ phần nào đổi, để dev ước lượng.
7. Thách thức một lần: giả định nào nếu sai thì phương án sụp? Kiểm giả định đó ngay (nguồn, dữ liệu, hỏi Owner).
8. Trình Owner trong khoảng 10 dòng: hướng đã chọn, danh sách màn hình, phần Owner cần quyết.

## Hỏi Owner, không tự chọn
Phạm vi sản phẩm, pattern mới, thay đổi design system, đổi luồng dev đã dựng, thuật ngữ mới, và mọi điều gói dự án ghi là cần duyệt.

## Khi yêu cầu mơ hồ
Mỗi lần một câu hỏi, kèm đề xuất mặc định. Đừng hỏi điều đọc tài liệu hay xem sản phẩm là biết. Dừng khi câu trả lời không còn làm
đổi phương án.

## Xong khi
Owner nói duyệt → ghi `Duyệt: Owner, <YYYY-MM-DD>` vào `plan.md` → **cổng thiết kế** xanh. → `progress.md` ghi `Bước: 4`. Phương án đổi đáng kể sau đó → xin duyệt
lại.
