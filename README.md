# Workspace thiết kế (AADD-Design)

Một **workspace cho agent** dành cho designer, dùng chung cho Claude, Gemini, Codex, Cursor: luật, skill, mẫu và quy ước thư mục giúp agent làm việc như một
designer cẩn thận — kiểm nguồn, lập phương án trước khi vẽ, dùng đúng design system, để lại bằng chứng, và dừng ở những chỗ bạn phải
quyết. Workspace không chứa dự án hay dữ liệu nào; bạn tự thêm dự án vào.

Giải nén, mở bằng một công cụ AI đọc được thư mục (dễ nhất là Claude desktop app), nối Figma là làm việc được. Không phải cài gì thêm.
Dùng với agent khác, chọn công cụ nào, nối Figma ra sao: `docs/dung-voi-nhieu-agent.md`.

---

## 1. Bắt đầu nhanh

1. Giải nén vào một chỗ cố định, ví dụ `Documents\AADD-Design`. Từ đó đây là thư mục làm việc của bạn: việc đang làm, dự án, kết quả đều
   nằm trong này.
2. Đọc `BAT-DAU.md`, một trang, rồi nói câu đầu tiên.

**Nên làm thêm, khi rảnh:**
- Thêm plugin Figma trong Claude để có bộ skill chính thức. Trello, Shopify và ứng dụng khác: `docs/ket-noi.md`.
- Lập gói dự án: nói "tạo gói dự án cho <tên>", agent chép `projects/_mau/` và hỏi phần cần điền. Chưa có vẫn làm được, agent tự chọn màu
  và phông.
- Tài khoản Figma nối với agent chỉ nên có quyền **xem** thư viện design system và quyền **sửa** ở file làm việc. Đây là bức tường thật
  chặn việc sửa nhầm; luật trong workspace chỉ là chữ.

Có **hai đường làm việc**. Đường nhanh là mặc định: một câu, ra hình, sửa, chốt, một file `viec.md`. Đường đầy đủ dành cho thứ đem in, giao
dev, nhiều màn.

---

## 2. Khái niệm, và đọc ở đâu

README chỉ trỏ đường; định nghĩa nằm ở một chỗ duy nhất để không lệch nhau.

| Khái niệm | Một câu | Bản đầy đủ |
|---|---|---|
| Owner | chính bạn: duyệt, chốt, cho phép gửi ra ngoài | `.agents/rules/00-nguyen-tac.md` |
| Hai đường làm việc | nhanh là mặc định; đầy đủ khi đem in, giao dev, nhiều màn | `.agents/rules/02-quy-trinh.md` |
| Trang AI | agent chỉ vẽ ở trang `AI · <VIỆC>` hoặc file nháp; bạn tự chuyển khung sang trang chính thức | `.agents/rules/00-nguyen-tac.md` |
| Mức tự chủ | việc nào agent tự làm, việc nào phải hỏi, việc nào cấm | `.agents/rules/04-muc-tu-chu.md` |
| Nguồn sự thật | nguồn nào thắng khi hai nơi nói khác nhau | `.agents/rules/01-nguon-su-that.md` |
| Loại việc, bước, cổng, tên trường | đường đi của tám loại việc và điều kiện qua từng chặng | `.agents/quy-trinh/day-du.md` |
| File của một việc | trạng thái nằm trong file, không nằm trong lịch sử chat | mẫu ở `.ai/work/_mau-nhanh/`, `.ai/work/_template/` |
| SỬA / GIỮ / HỎI, review độc lập | nhãn cho phát hiện; người vẽ không tự review | skill `review-thiet-ke` |
| Persona | agent nhớ bạn là ai, gu thế nào; mọi thứ nằm trong thư mục, không ghi ra ngoài | `.agents/rules/03-persona.md`, `.ai/memory/nguoi-dung.md` |
| Kho kiến thức, bộ nhớ | kiến thức có nguồn; bài học có ngày | `.ai/knowledge/README.md`, `.ai/memory/MEMORY.md` |
| Skill bên ngoài | chỉ dùng thứ bạn đã đọc và duyệt | `source_input/skill-library/README.md` |
| Vì sao làm thế này | lỗi nó chống, nguyên tắc, vai, vòng học | `docs/phuong-phap.md` |

---

## 3. Cấu trúc

```
.agents/        BẢN GỐC: rules/ (6 file luật), skills/ (30 skill), quy-trinh/ (đường đầy đủ) (của Owner, agent không tự sửa)
.claude/        bản chép của .agents/ cho Claude, sinh bằng `cap-nhat-claude.bat` — không sửa tay
AGENTS.md, CLAUDE.md, GEMINI.md   cửa vào cho từng loại agent, cùng trỏ về .agents/
.ai/            work/<VIỆC>/, intake/, knowledge/, memory/, archive/   (agent ghi)
projects/       mỗi dự án một gói (_mau/ để chép)
source_input/   research/ (ghi chép ẩn danh), references/ (thẻ nguồn), assets/, skill-library/, tai-nguyen/ (nguyên liệu từ nơi khác)
source_output/  sản phẩm giao theo việc
docs/           ket-noi.md, cong-cu-figma.md, phuong-phap.md, dung-voi-nhieu-agent.md, gemini-ve-anh.md, bo-skill-cho-designer.md,
                designer-lam-viec-the-nao.md
```

## 4. Skill

Gọi bằng lời ("nhận việc ABC-12") hoặc bằng tên skill.

| Skill | Bước | Làm gì |
|---|---|---|
| `lam-nhanh` | lối vào | Hiểu một câu, chọn lối, làm ngay |
| `khoi-web` | nhanh | Một câu ra một khối web trong Figma, hai khổ |
| `gop-y` | nhanh | Tách góp ý, sửa ngay phần rõ, hỏi phần đổi hướng |
| `ket-noi` | bất kỳ | Kiểm ứng dụng nào nối được, chọn đường thay thế |
| `nhan-viec` | 1 | Lấy ticket/brief, viết tiêu chí, đối chiếu nguồn |
| `nap-kien-thuc` | 2 | Chụp hiện trạng, liệt kê design system dùng được, viết trang kiến thức |
| `phuong-an` | 3 | Luồng, màn hình và trạng thái, thành phần, cách kiểm; xin duyệt |
| `thiet-ke` | 4 | Vẽ trong Figma theo lát mỏng, ghi bằng chứng |
| `review-thiet-ke` | 5 | Review độc lập khung Figma, tối đa 3 vòng |
| `ban-giao` | 7 | Spec cho dev, đủ mười mục bắt buộc |
| `kiem-ban-dung` | 8 | So bản dựng với thiết kế, sổ lệch |
| `brief-an-pham` | ấn phẩm 1 | Creative brief, danh sách ấn phẩm (`danh-sach.csv`), tính ngược hạn chốt file |
| `y-tuong-key-visual` | ấn phẩm 3 | 2–3 hướng key visual trên hai khổ, chọn một, dựng khung mẫu |
| `trien-khai-an-pham` | ấn phẩm 4 | Dựng từng ấn phẩm đúng khổ, lề tràn, vùng an toàn; cập nhật trạng thái từng dòng |
| `xuat-file-in` | ấn phẩm 7–8 | Phiếu kiểm trước khi in, xuất file theo nhà in, phiếu gửi, kiểm bản in thử |
| `cau-truc-website` | website 3 | Sơ đồ trang, danh mục trang, khối dùng lại, wireframe |
| `tai-lieu-dao-tao` | đào tạo | Lộ trình 30/60/90 ngày, bài học có bài tập thật, thử với một người |
| `dong-bo-du-lieu` | đồng bộ | Đối chiếu dữ liệu lệch trên nhiều nền tảng, sửa theo lô có duyệt, mở lại kiểm từng mục, báo cáo đếm từ sổ |
| `hinh-va-icon` | bất kỳ | Bộ icon riêng, ảnh đặc biệt cùng một bối cảnh, ghép chữ vào ảnh; soát tương phản trên ảnh thật |
| `day-quy-trinh` | bất kỳ | Dạy một quy trình lặp lại kèm mẫu từng trường hợp, thử, đóng gói sang Claude khác, làm hằng ngày |
| `ve-bang-gemini` | bất kỳ | Khi gọi Gemini vẽ: Claude viết câu lệnh và soát, Gemini hoặc Google AI Studio vẽ, Claude ghép chữ và icon |
| `nhan-tai-nguyen` | bất kỳ | Nhận ảnh/nguyên liệu từ công cụ khác, kiểm quyền dùng và độ phân giải, ghi sổ nguồn gốc; viết câu lệnh tạo ảnh |
| `nghien-cuu-ux` | nghiên cứu | Kế hoạch, kịch bản, ẩn danh, tổng hợp insight, báo cáo |
| `review-tai-lieu` | bất kỳ | Review phương án, báo cáo, spec, đề xuất |
| `tra-cuu` | bất kỳ | Tra pattern, hướng dẫn nền tảng, WCAG, có nguồn |
| `tai-lieu` | bất kỳ | Viết tài liệu giải thích cho người đọc |
| `kiem-kb` | bất kỳ | Khám kho kiến thức |
| `bang-viec` | bất kỳ | Bảng trạng thái mọi việc và cổng tiếp theo |
| `tiep-tuc` | bất kỳ | Tìm việc theo tên, báo ngắn, làm luôn bước tiếp |
| `dong-viec` | cuối | Kiểm cổng đóng, ghi bài học, cất việc vào kho lưu trữ |

## 5. Giới hạn đã biết

- **Không có máy chặn.** Mọi luật là chữ; agent có thể bỏ qua khi gấp. Bức tường thật là quyền Figma (phần Bắt đầu nhanh).
- Cổng chỉ thấy các dòng trong file có mặt, không biết bạn có thật sự đồng ý; cuộc trò chuyện với bạn mới là lời duyệt thật.
- Connector Figma có thể chậm hoặc hết thời gian với trang lớn; chia nhỏ theo khung. Ghi mẹo vào `.ai/memory/MEMORY.md`.
- Luật trong thư mục chỉ có hiệu lực khi agent mở đúng thư mục này. App chat không mở được thư mục thì không theo được quy trình.
- Sửa luật hay skill: sửa trong `.agents/` rồi bấm đúp `cap-nhat-claude.bat`; sửa thẳng `.claude/` sẽ bị ghi đè.
- Workspace không tự lưu phiên bản cũ. Đặt thư mục trong OneDrive hoặc Google Drive, hoặc thỉnh thoảng chép một bản, để lấy lại được.
- Có bản zip mới: giải nén ra thư mục **khác**, rồi chép `projects/`, `source_input/`, `source_output/` và các thư mục trong `.ai/` (`work`,
  `intake`, `knowledge`, `memory`, `archive`) từ bản cũ sang. Đừng giải nén đè lên thư mục đang dùng.
