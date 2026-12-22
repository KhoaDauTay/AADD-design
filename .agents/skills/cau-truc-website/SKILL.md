---
name: cau-truc-website
description: Bước 3 của việc website. Lập cấu trúc site trước khi vẽ - mục tiêu và người xem, sơ đồ trang (sitemap), danh mục trang với mục đích và nội dung từng trang, các khối dùng lại, wireframe mức thấp - rồi trình Owner duyệt. Dùng khi Owner nói "làm website mới", "landing page", "site cần những trang nào", "sitemap", "wireframe".
argument-hint: '<MÃ VIỆC>'
---

# cau-truc-website — sơ đồ trang và wireframe

Vẽ giao diện đẹp trên một cấu trúc sai là làm hai lần. Bước này chốt **có những trang nào, mỗi trang để làm gì, nội dung xếp ra sao**.

## Vào → ra
Vào: `task.md` của việc `website`, `thuong-hieu.md`, nội dung có sẵn (site cũ, tài liệu sản phẩm). Ra: `plan.md` có sơ đồ trang và danh
mục trang, wireframe trong trang `AI · <VIỆC>`, `Duyệt` của Owner.

## Các bước
1. **Mục tiêu và người xem**: site để làm gì (giới thiệu, thu khách hàng tiềm năng, tuyển dụng, sự kiện…); ai xem, đến từ đâu (quảng
   cáo, tìm kiếm, link trong email); **một** hành động chính muốn người xem làm. Ghi vào `plan.md`.
2. **Có sẵn chưa**: site cũ có trang nào giữ lại, link cũ nào phải giữ (để không gãy link quảng cáo đang chạy); có nhiều website cùng
   đợt thì chúng có dùng chung khối hay chung khung không — nếu có, thiết kế bộ khối dùng chung trước, rồi mới tới từng site.
3. **Sơ đồ trang** (dạng cây, có đường dẫn dự kiến):
   ```
   Trang chủ (/)
   ├── Giải pháp (/giai-phap)
   │   └── <từng giải pháp> (/giai-phap/<ten>)
   ├── Khách hàng (/khach-hang)
   ├── Bảng giá (/bang-gia)
   └── Liên hệ (/lien-he)
   ```
   Site giới thiệu nhỏ thường 1–2 tầng; mọi trang quan trọng tới được trong 3 lần bấm.
4. **Danh mục trang** (bảng): trang, mục đích, người xem chính, hành động chính, các khối theo thứ tự, nội dung ai cung cấp, đã có
   nội dung chưa. Trang nào chưa có nội dung → `Câu hỏi mở` gửi người yêu cầu.
5. **Danh mục khối dùng lại**: hero, logo khách hàng, tính năng, số liệu, lời chứng thực, bảng giá, câu hỏi thường gặp, kêu gọi hành
   động, form, chân trang… Mỗi khối ghi trang nào dùng. Khối dùng ≥ 2 lần → component.
6. **Điều hướng**: menu chính (tối đa 5–7 mục), menu trên điện thoại, chân trang, nút hành động chính luôn thấy ở đâu.
7. **Wireframe mức thấp** trong Figma: hộp xám, chữ thật cho tiêu đề và nút, đúng thứ tự khối; khổ máy tính và điện thoại cho trang chủ
   và một trang mẫu mỗi loại. Chưa màu, chưa ảnh. Chưa nối Figma thì vẽ sơ đồ trang và khung xám trang
   chủ thành bản xem tạm theo mục 5 của `lam-nhanh`; duyệt cấu trúc trên hình đó được.
8. Thách thức một lần: người xem đến từ quảng cáo có thấy ngay điều họ tìm không? hành động chính có ở màn hình đầu tiên không?
9. Trình Owner: sơ đồ trang, danh mục trang, link wireframe, các câu hỏi về nội dung. Owner duyệt → `Duyệt: Owner, <ngày>`.

## Không bao giờ
- Bịa số liệu, tên khách hàng, lời chứng thực để lấp chỗ; dùng chữ giữ chỗ ghi rõ `[CẦN NỘI DUNG]`.
- Tự quyết đường dẫn trang thay cho đường dẫn đang chạy quảng cáo hay đã in trên ấn phẩm; hỏi.

## Xong khi
`plan.md` có sơ đồ trang, danh mục trang, danh mục khối, wireframe đã duyệt; **cổng thiết kế** xanh. Ghi `Bước: 4` vào `progress.md`.
