---
name: tai-lieu-dao-tao
description: Làm tài liệu đào tạo cho designer mới vào team - xác định người học và mục tiêu, lộ trình tuần đầu và 30/60/90 ngày, bài học kèm bài tập thực hành trên chính workspace này, checklist, câu hỏi tự kiểm - rồi thử với một người và sửa. Dùng khi Owner nói "tài liệu training", "onboarding designer mới", "hướng dẫn người mới", "lộ trình cho người mới".
argument-hint: '<MÃ VIỆC hoặc chủ đề đào tạo>'
---

# tai-lieu-dao-tao — đào tạo designer mới

Tài liệu đào tạo tốt đo bằng việc người mới **làm được**, không phải đọc xong. Mỗi bài học kết thúc bằng một việc thật nhỏ.

## Vào → ra
Vào: `task.md` loại `đào tạo`. Ra: lộ trình trong `plan.md` (Owner duyệt); bài học, bài tập, checklist trong `source_output/<VIỆC>/`;
ghi chép buổi thử trong `progress.md`.

## 1. Người học và mục tiêu
- Người học: kinh nghiệm (mới ra trường / đã đi làm), công cụ đã quen, ngôn ngữ.
- Sau đào tạo, người mới **làm được** gì, viết bằng động từ kiểm được: "tự nhận một việc nhỏ và đi hết 9 bước", "dựng một ấn phẩm đúng
  thương hiệu và qua phiếu kiểm trước khi in", "tìm đúng component trong thư viện". Tối đa 5–7 mục tiêu.

## 2. Lộ trình (đưa vào `plan.md`, xin Owner duyệt)
Gợi ý khung, chỉnh theo team:
- **Trước ngày đầu**: tài khoản (Figma, công cụ AI, tracker), quyền vào thư mục workspace, người kèm (buddy).
- **Tuần 1 — làm quen**: công ty và sản phẩm; thương hiệu; design system; workspace AI và 9 bước; quy trình in ấn và website của team.
- **Tuần 2–4 — làm có kèm**: một việc `nhỏ`, một ấn phẩm chuyển khổ, một trang website từ khối có sẵn; người kèm review.
- **30/60/90 ngày**: tự làm việc `nhỏ` → tự làm một lô ấn phẩm hay một trang web → kèm người mới khác. Mỗi mốc một tiêu chí kiểm được.
Bảng: bài, mục tiêu phục vụ, thời lượng, hình thức (đọc, xem, làm), bài tập, ai kiểm.

## 3. Viết bài học
Mỗi bài một file Markdown trong `source_output/<VIỆC>/`:
- Vì sao bài này quan trọng (2–3 câu, gắn với việc thật của team).
- Nội dung chính: ngắn, có hình (ảnh chụp Figma, sơ đồ), ví dụ đúng và ví dụ sai đặt cạnh nhau.
- **Bài tập thực hành** trên chính workspace: một việc mẫu đã chuẩn bị sẵn trong `.ai/work/` (dữ liệu giả), hoặc một ấn phẩm cũ để làm
  lại. Ghi rõ "xong khi nào".
- 3–5 câu hỏi tự kiểm (có đáp án ở cuối).
- Lỗi người mới hay mắc, lấy từ `Sổ phát hiện` và `Lỗi lọt` của các việc cũ (đã ẩn tên người).
Kèm: checklist tuần đầu, bảng thuật ngữ (Việt – Anh) của team, danh sách link (thư viện, file mẫu, `nha-in.md`, `thuong-hieu.md`).

## 4. Thử và sửa
- Thử với một designer mới hoặc nhờ Owner đóng vai người mới: làm theo tài liệu, không được hỏi người viết.
- Ghi vào `progress.md`: chỗ kẹt, chỗ hiểu sai, thời gian thật so với dự kiến. Sửa rồi mới phát hành.
- Chạy `review-tai-lieu` trong phiên mới trước khi phát hành.

## Định dạng
Mặc định Markdown (dễ sửa, xuất PDF được). Owner muốn slide hay trang tài liệu dùng chung → chuyển từ Markdown, không viết lại từ đầu.
Tài liệu không chứa đường dẫn hay ghi chú nội bộ của agent.

## Xong khi
Lộ trình đã duyệt, mỗi mục tiêu có bài học và bài tập, đã thử với một người và sửa chỗ kẹt, review không còn `SỬA`. Ghi `Bước` sau mỗi chặng: lộ trình duyệt → 3, viết xong
→ 4, review xong → 5, thử xong → 6, rồi skill `dong-viec`.
