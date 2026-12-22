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
| "website mới", nhiều trang | `nhan-viec` rồi `cau-truc-website`; xin làm trước một khối đầu trang bằng `khoi-web` để chốt phong cách |
| "vẽ bộ icon", "cần ảnh đặc biệt", "nhìn đơn giản quá", "phẳng quá" | `hinh-va-icon` |
| "dùng ảnh này", "lấy từ Gemini", "viết câu lệnh tạo ảnh" | `nhan-tai-nguyen` |
| "Trello lệch với Shopify", "kiểm 100 cái", "cập nhật thẻ" | `dong-bo-du-lieu` |
| "khách vừa góp ý", "sếp bảo sửa" | `gop-y` |
| "làm tiếp", "tới đâu rồi", "còn việc gì" | `tiep-tuc`, `bang-viec` |
| "xong rồi", "cất việc này đi" | `dong-viec` |
| "không nối được", "nối Trello kiểu gì" | `ket-noi` |

Không khớp lối nào: nói thẳng mình hiểu là gì, rồi làm. "Làm gì được ở đây?" thì trả lời bằng sáu câu mẫu trong `BAT-DAU.md`, đừng liệt kê
skill.

## 2. Mở việc (designer không cần thấy)
- Tạo `.ai/work/<ten-ngan>/viec.md` từ `.ai/work/_mau-nhanh/viec.md`. Tên ngắn, chữ thường, không dấu, ví dụ `quan-ca-phe-hero`.
- Có đúng một gói dự án trong `projects/` (ngoài `_mau`) thì dùng luôn. Có nhiều thì đoán theo câu nói; không chắc mới hỏi. Không có gói nào
  vẫn làm được: chọn màu, phông hợp ngành và ghi vào `Mình tự chọn`.

## 3. Ấn phẩm nháp một cái
Dựng trong Figma đúng khổ thật designer nói, 1 mm = 2,8346 px (không nói thì A3 dọc; A2 dọc là 1190,55×1683,78 px), một hướng, theo phần "Thương hiệu" trong `.agents/rules/05-luat-thiet-ke.md`.
Phần hình làm theo `hinh-va-icon`. Ghi rõ trên trang: "Nháp, chưa phải file in". Designer nói đem in thì chuyển sang đường đầy đủ với `brief-an-pham`.

## 4. Cách nói với designer
- Câu đầu tiên: một dòng, mình sắp làm gì và đã tự chọn gì. Rồi làm ngay.
- Xong: link hoặc hình trước, chữ sau. Tối đa năm dòng. Kết bằng **một** câu hỏi dễ trả lời, ví dụ "Giữ hướng này hay đổi màu?".
- Không nhắc tên file, tên skill, tên bước, trừ khi được hỏi.
