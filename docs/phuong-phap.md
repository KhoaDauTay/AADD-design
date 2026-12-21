# Phương pháp — thiết kế có AI hỗ trợ, có kiểm soát

Workspace này là bản cho designer của AADD (*AI-Assisted Architecture and Agent-Driven Development*), phương pháp mà team kỹ sư dùng.
Ý tưởng giữ nguyên; cái thay đổi là đối tượng làm việc: khung Figma và nghiên cứu người dùng thay cho code, checklist do agent tự đọc
thay cho script và hook, vì designer không dùng git hay Claude Code.

## 1. Giải quyết vấn đề gì

Agent AI làm nhanh nhưng hay quên và tự tin quá mức. Với thiết kế, các lỗi thường gặp là:

| Mã | Lỗi | Cách chống |
|---|---|---|
| L1 | Agent tin nhầm nguồn: file Figma cũ, bản thử chưa duyệt, tài liệu đã lỗi thời | Thang nguồn sự thật, kho kiến thức có link nguồn |
| L2 | Mất trạng thái giữa các cuộc trò chuyện | Bốn file của việc trong workspace (`progress.md`), không dựa vào lịch sử chat |
| L3 | Agent vẽ lại thứ thư viện đã có, hoặc sửa nhầm thư viện | Luật design system, chỉ ghi vào trang AI, cấm sửa thư viện |
| L4 | Thiết kế chỉ có trạng thái đẹp, thiếu tải/rỗng/lỗi | Bảng trạng thái trong phương án, trục "đủ trạng thái" khi review |
| L5 | Bịa insight, bịa câu trích, suy rộng từ một hai người | Mỗi insight dẫn về ghi chép gốc, ghi số người, cấm bịa |
| L6 | Lộ thông tin người tham gia nghiên cứu | Ẩn danh trước khi lưu, bản ghi để ở kho của team |
| L7 | Không ai rà lại được vì sao chọn hướng này | Sổ quyết định có vai và căn cứ; bảng bằng chứng theo tiêu chí |
| L8 | Tự review bài của mình nên không thấy lỗi | Review trong cuộc trò chuyện mới, chỉ đưa tiêu chí và nguồn |

## 2. Nguyên tắc

| # | Nguyên tắc |
|---|---|
| N1 | Agent biết đúng điều cần, không thừa. Đọc file theo bước, không đọc tràn lan |
| N2 | Nguồn có thứ tự tin cậy; hai nguồn có thẩm quyền trái nhau thì hỏi |
| N3 | Review độc lập với người vẽ (cuộc trò chuyện khác) |
| N4 | Luật quan trọng phải được kiểm; chỗ nào chỉ là chữ thì ghi rõ là chỉ là chữ |
| N5 | Không có bằng chứng thì chưa xong |
| N6 | Người duyệt ít điểm, đúng chỗ quan trọng: duyệt phương án, chốt thiết kế, đồng ý gửi ra ngoài |
| N7 | Mọi việc để lại vết có ngày, rà lại được |
| N8 | Một bước chỉ thành **bắt buộc** khi nó chữa một lỗi đã thấy và đã đo được là có ích. Bước chặn việc không đảo ngược được thì bắt buộc ngay |

## 3. Mức kiểm soát — nói thật

Bản kỹ sư có máy chặn thật (hook chặn push khi cổng đỏ). Bản designer **không có máy chặn**: mọi luật là chữ, agent tự theo, và các
cổng là checklist agent tự kiểm bằng cách đọc file. Hệ quả:

- Agent có thể bỏ qua luật khi gấp. Owner nên nhìn bảng `bang-viec` thường xuyên và đọc dòng `Duyệt` trước khi để agent vẽ.
- Bức tường thật nằm ở **quyền trong Figma**: cho tài khoản dùng với connector quyền xem thư viện (không quyền sửa), quyền sửa chỉ
  ở file làm việc. Đây là cách duy nhất chặn chắc việc sửa nhầm thư viện.
- Dòng duyệt do agent ghi sau khi Owner nói đồng ý; checklist chỉ thấy dòng đó có mặt, không biết ai đã nói. Cuộc trò chuyện với
  Owner mới là lời duyệt thật.

## 4. Vòng đời một việc

Hiểu việc → Phương án → Owner duyệt → Vẽ → Review độc lập → Chốt → Bàn giao → Kiểm bản dựng → Đóng.

| Giai đoạn | Vai | Bước | Cổng |
|---|---|---|---|
| Hiểu việc | Nghiên cứu | 1 nhận việc, 2 nạp kiến thức | phương án |
| Phương án | Thiết kế, Thử nghiệm | 3 phương án | Owner duyệt → thiết kế |
| Vẽ và kiểm | Thiết kế; Phản biện và Đánh giá ở cuộc trò chuyện khác | 4 vẽ, 5 review | trình |
| Giao | Owner, Viết tài liệu | 6 chốt, 7 bàn giao, 8 kiểm bản dựng, 9 đóng | bàn giao, đóng |

## 5. Vai

Vai là *kiểu suy nghĩ* một bước cần, không phải chức danh. Mỗi dòng trong `decisions.md` ghi vai.

| Vai | Làm gì |
|---|---|
| Điều phối | Chia việc, chọn skill, giữ trạng thái |
| Nghiên cứu | Tìm và kiểm nguồn, tổng hợp dữ liệu người dùng |
| Thiết kế | Viết bất biến, phương án, vẽ |
| Thử nghiệm | Biến điều chưa chắc thành phép thử nhỏ (prototype, test nhanh) |
| Phản biện | Review độc lập, tìm cách bác bỏ |
| Đánh giá | Đo kết quả so với tiêu chí (tương phản, nhiệm vụ thành công) |
| Viết tài liệu | Viết cho người khác đọc |
| Owner | Duyệt, chốt, quyết phạm vi |

Một agent đóng nhiều vai trong cùng cuộc trò chuyện **không** phải review độc lập.

## 6. Kiến thức và nguồn

- **Thang nguồn sự thật**: sản phẩm đang chạy thắng; ticket là việc cần làm, không phải sự thật.
- **Kho kiến thức** (`.ai/knowledge/`): trang viết theo việc, mỗi khẳng định có nguồn; `nháp` cho tới khi Owner kiểm.
- **Nguồn tham khảo** (`source_input/references/`): tài liệu bên ngoài đã chọn, mỗi nguồn một thẻ; chỉ cho lời khuyên cách làm.
- **Đã có sẵn chưa**: trước khi vẽ thứ mới, tìm trong thư viện, sản phẩm, pattern phổ biến; ghi kết quả vào `plan.md`.

## 7. Vòng học

1. **Trong lúc làm, chỉ ghi**: quyết định có lý do, bằng chứng, hướng đã thử mà hỏng, số đo.
2. **Mỗi tuần hoặc mỗi tháng**, Owner (hoặc agent theo yêu cầu) đọc số đo và sổ phát hiện của các việc đã đóng: lỗi nào lặp lại, lỗi
   nào lọt tới bản dựng.
3. **Bài học**: lỗi lặp lại hoặc gây hại thành một dòng trong `.ai/memory/MEMORY.md`; khi đã chứng minh có ích thì đề xuất thành luật
   trong `.claude/` (Owner sửa).

## 8. Giả thuyết cần đo

Mỗi cơ chế phải chứng minh nó đáng tồn tại. Workspace chỉ đưa giả thuyết và số đo; mốc so sánh và ngưỡng tự đặt sau vài việc đầu.

| Mã | Giả thuyết | Số đo |
|---|---|---|
| G1 | Phương án được duyệt trước giúp ít phải vẽ lại | tiêu chí đổi sau duyệt, số vòng review |
| G2 | Review ở cuộc trò chuyện mới bắt được nhiều lỗi hơn tự soát | số `SỬA` mỗi vòng, lỗi lọt tới bản dựng |
| G3 | Bảng trạng thái làm giảm lỗi thiếu trạng thái khi dev dựng | số dòng `chặn` trong sổ lệch bản dựng |
| G4 | Bốn file của việc làm hết chuyện báo sai tiến độ | số lần Owner phải sửa báo cáo của agent |

Không đạt thì sửa hoặc bỏ, không giữ vì thói quen.
