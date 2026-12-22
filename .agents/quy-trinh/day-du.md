# Đường đầy đủ — các bước và cổng kiểm

Chỉ đọc file này khi việc đi **đường đầy đủ** (cách chọn đường: `.agents/rules/02-quy-trinh.md`). Mỗi skill nói cách làm một bước; file
này nói thứ tự.

Tên trường trong các file của việc là cố định, agent và skill `bang-viec` đọc theo đúng chữ: `Loại`, `Duyệt`, `Chốt thiết kế`,
`Tiêu chí nghiệm thu`, `Đối chiếu`, `Câu hỏi mở`, `Kiểm chứng`, `Đã có sẵn`, `Bằng chứng`, `Vòng review`, `Bước`, `Đang ở`,
`Bước tiếp theo`, `File Figma`, `Trang AI`, `Hạn`, `Người yêu cầu`.

## Tám loại việc
Ghi `Loại` trong `task.md`. Mỗi loại có đường đi riêng (các bảng ở dưới); cổng kiểm theo loại.

| Loại | Khi nào |
|---|---|
| `đầy đủ` | màn hình sản phẩm: flow mới, tính năng mới, cần pattern mới |
| `nhỏ` | sửa một màn hoặc vài trạng thái, chỉ dùng thứ có sẵn |
| `lỗi` | thiết kế lệch spec hoặc design system, hay bản dựng lệch thiết kế |
| `ấn phẩm` | ấn phẩm in và sự kiện (poster, standee, backdrop, brochure, thẻ tên…), thường là **một lô** nhiều ấn phẩm cùng chiến dịch |
| `website` | thiết kế website hoặc landing page trong Figma, bàn giao cho dev dựng |
| `đào tạo` | tài liệu đào tạo, hướng dẫn cho designer mới vào team |
| `nghiên cứu` | chỉ nghiên cứu người dùng hoặc tra cứu, không vẽ |
| `đồng bộ` | đối chiếu và sửa cho khớp cùng một bộ dữ liệu trên nhiều nền tảng (qua trình duyệt hoặc connector) |

Việc không có ticket: dùng tên thư mục ngắn, chữ thường, tự điền `task.md`, nguồn của tiêu chí là `Owner, <ngày>`. Việc `nhỏ` hay `lỗi`
mà hoá ra cần pattern mới hoặc đổi flow → chuyển sang `đầy đủ` và báo Owner.

## Đường đi: màn hình sản phẩm (`đầy đủ`, `nhỏ`, `lỗi`)

| Bước | Skill | Kết quả | Qua bước khi |
|---|---|---|---|
| 1. Nhận việc, đối chiếu yêu cầu | `nhan-viec` | `task.md` | – |
| 2. Nạp kiến thức, chụp hiện trạng | `nap-kien-thuc` | trang kiến thức `nháp` | **cổng phương án** |
| 3. Phương án | `phuong-an` | `plan.md`, `decisions.md` | **Owner duyệt**, rồi **cổng thiết kế** |
| 4. Thiết kế trong Figma | `thiet-ke` | khung trong trang `AI · <VIỆC>` | mỗi tiêu chí có bằng chứng |
| 5. Review, tối đa 3 vòng | `review-thiet-ke` | sổ phát hiện trong `progress.md` | **cổng trình** |
| 6. Trình bày, chốt | – | `Chốt thiết kế: Owner, <ngày>` | **Owner chốt** |
| 7. Bàn giao cho dev | `ban-giao` | `source_output/<VIỆC>/` | **cổng bàn giao** |
| 8. Kiểm bản dựng (tuỳ chọn) | `kiem-ban-dung` | sổ lệch trong `progress.md` | Owner đồng ý kết quả |
| 9. Đóng việc | `dong-viec` | kiến thức cập nhật, số đo | **cổng đóng**, chuyển thư mục vào `.ai/archive/` |

`nhỏ`: 1 → 4 → 5 → 6 → 7 → 9, Owner gật trong chat thì ghi `Duyệt` vào `task.md`. `lỗi`: 1 → 4 (sửa) → 5 → 6 → 7 → 9, cần tiêu chí
"đúng ra phải thế nào" kèm nguồn. Hai loại này không bắt buộc trang kiến thức.

## Đường đi: ấn phẩm in và sự kiện (`ấn phẩm`)
Một lô ấn phẩm là **một việc**; từng ấn phẩm là một dòng trong `danh-sach.csv` của việc đó.

| Bước | Skill | Kết quả | Qua bước khi |
|---|---|---|---|
| 1. Nhận brief, lập danh sách ấn phẩm | `brief-an-pham` | `task.md`, `danh-sach.csv` | – |
| 2. Nạp thương hiệu, thông số nhà in, ấn phẩm cũ | `nap-kien-thuc` | ghi chú trong `task.md`, thông số trong `nha-in.md` | **cổng phương án** |
| 3. Ý tưởng: 2–3 hướng key visual | `y-tuong-key-visual` | phác thảo trong trang AI, `plan.md` | **Owner (và người yêu cầu) chọn một hướng**, ghi `Duyệt`; **cổng thiết kế** |
| 4. Triển khai từng ấn phẩm theo danh sách | `trien-khai-an-pham` | khung đúng khổ in, cột `trang_thai` cập nhật | mỗi ấn phẩm có bằng chứng |
| 5. Review thương hiệu + in ấn, tối đa 3 vòng | `review-thiet-ke` | sổ phát hiện | **cổng trình** |
| 6. Duyệt từng ấn phẩm | – | `trang_thai = đã duyệt` từng dòng | Owner (và người yêu cầu) duyệt |
| 7. Xuất file in, kiểm trước khi in | `xuat-file-in` | file in + phiếu gửi nhà in trong `source_output/<VIỆC>/` | **cổng xuất in**; **Owner tự gửi nhà in** |
| 8. Kiểm bản in thử (proof) | `xuat-file-in` | kết quả proof trong `progress.md` | Owner đồng ý bản in thử |
| 9. Đóng việc | `dong-viec` | số đo, bài học | **cổng đóng** |

Bước 8 **không được bỏ** với ấn phẩm in số lượng lớn hoặc khổ lớn; chỉ Owner cho bỏ, ghi `Bước 8: bỏ qua, Owner, <ngày>`.

## Đường đi: website (`website`)

| Bước | Skill | Kết quả | Qua bước khi |
|---|---|---|---|
| 1. Nhận việc | `nhan-viec` | `task.md` | – |
| 2. Nạp thương hiệu, nội dung, site cũ | `nap-kien-thuc` | trang kiến thức `nháp` | **cổng phương án** |
| 3. Cấu trúc site: sơ đồ trang, danh mục trang, wireframe | `cau-truc-website` | `plan.md`, wireframe trong trang AI | **Owner duyệt**; **cổng thiết kế** |
| 4. Thiết kế giao diện, đủ các khổ màn hình | `thiet-ke` (phần website) | khung trong trang AI | mỗi trang có bằng chứng |
| 5. Review, tối đa 3 vòng | `review-thiet-ke` | sổ phát hiện | **cổng trình** |
| 6. Trình bày, chốt | – | `Chốt thiết kế: Owner, <ngày>` | **Owner chốt** |
| 7. Bàn giao cho dev | `ban-giao` (phần website) | spec trong `source_output/<VIỆC>/` | **cổng bàn giao** |
| 8. Kiểm bản dựng (tuỳ chọn) | `kiem-ban-dung` | sổ lệch | Owner đồng ý kết quả |
| 9. Đóng việc | `dong-viec` | số đo | **cổng đóng** |

## Đường đi: tài liệu đào tạo (`đào tạo`)

| Bước | Skill | Kết quả | Qua bước khi |
|---|---|---|---|
| 1. Nhận việc: ai học, học xong làm được gì | `nhan-viec` | `task.md` | – |
| 2. Lộ trình: mục tiêu, bài học, bài tập, cách đánh giá | `tai-lieu-dao-tao` | `plan.md` | **Owner duyệt** lộ trình |
| 3. Viết bài học, bài tập, checklist | `tai-lieu-dao-tao` | `source_output/<VIỆC>/` | mỗi mục tiêu có bài học và bài tập |
| 4. Review, tối đa 3 vòng | `review-tai-lieu` | sổ phát hiện | không còn `SỬA` |
| 5. Thử với một người (designer mới, hoặc Owner đóng vai) | `tai-lieu-dao-tao` | ghi chép thử trong `progress.md` | chỗ người thử bị kẹt đã sửa |
| 6. Phát hành, đóng | `dong-viec` | `Chốt thiết kế: Owner, <ngày>` | **cổng đóng** |

## Đường đi: đồng bộ dữ liệu (`đồng bộ`)
Skill `dong-bo-du-lieu`: chuẩn bị → kiểm kê (chỉ đọc) → **Owner duyệt phạm vi sửa** → sửa thử 2–3 mục → Owner gật → sửa theo lô →
kiểm lại từng mục trên mọi nền tảng → báo cáo đếm từ `doi-chieu.csv` → `dong-viec`. Việc chỉ được đóng khi mọi mục đã khớp, hoặc các mục còn
lại đã được Owner nhận là `cần người`.

## Đường đi: nghiên cứu (`nghiên cứu`)
`nghien-cuu-ux` → `review-tai-lieu` → `dong-viec`. Cần `task.md` có câu hỏi nghiên cứu được Owner duyệt.

## Các cổng (checklist, agent tự kiểm bằng cách đọc file)
Không có script; agent đọc file của việc và liệt kê từng điều chưa đạt. Cổng đỏ thì sửa nguyên nhân hoặc hỏi Owner; **không bao giờ
sửa file chỉ để qua cổng**.

- **Cổng phương án**: mọi tiêu chí trong `task.md` có nguồn và `Đối chiếu` là `khớp`; mọi `Câu hỏi mở` đã đánh dấu `[x]` (câu ghi "hỏi sau" có mặc định tạm thì không chặn, trừ câu đổi phạm vi); `Loại` và
  `Hạn` đã điền; dòng `KB` đã điền (`đầy đủ`, `website`). Thêm cho `ấn phẩm`: `danh-sach.csv` có đủ khổ, số lượng, chất liệu cho mọi
  dòng; thông số nhà in đã có (gói dự án hoặc hỏi được); `Hạn` đã trừ thời gian nhà in cần.
- **Cổng thiết kế**: `plan.md` có `Duyệt: Owner, <ngày>` (`nhỏ`: trong `task.md`; `lỗi`: không cần); `task.md` có `File Figma` và
  `Trang AI`; bảng `Kiểm chứng` phủ mọi tiêu chí (`nhỏ`, `lỗi` không có `plan.md`: thay bằng mọi tiêu chí trong `task.md` có nguồn và
  `khớp`). Thêm cho `ấn phẩm`: hướng key visual đã chọn ghi trong `plan.md`. Thêm cho
  `website`: sơ đồ trang và danh mục trang đã duyệt.
- **Cổng trình**: mọi tiêu chí (với `ấn phẩm`: mọi dòng của đợt đang trình trong `danh-sach.csv`) có bằng chứng `đạt` với link Figma có `node-id`;
  `Vòng review` từ 1 đến 3; không còn `SỬA` chưa xử lý; mọi `HỎI` đã có câu trả lời của Owner.
- **Cổng bàn giao** (`đầy đủ`, `nhỏ`, `lỗi`, `website`): có `Chốt thiết kế: Owner, <ngày>`; khung đã được Owner chuyển sang trang chính
  thức và link mới đã ghi vào `progress.md`.
- **Cổng xuất in** (`ấn phẩm`): xét **từng ấn phẩm**, không đợi cả lô. Trước khi xuất: dòng đó là `đã duyệt` và phiếu kiểm trước khi in của
  skill `xuat-file-in` đạt. Trước khi Owner gửi nhà in: đã đo khổ file thật, tên file theo quy ước, có trong phiếu gửi nhà in.
- **Cổng đóng**: sản phẩm giao đủ (spec bàn giao đủ mục bắt buộc / file in và phiếu gửi, mọi dòng `danh-sach.csv` là `đã in` hoặc Owner
  cho bỏ / báo cáo đồng bộ đếm từ sổ / tài liệu đào tạo đã thử / báo cáo nghiên cứu
  đã review); bước kiểm sau cùng xong hoặc ghi bỏ qua; trang kiến thức liên quan đã cập nhật (`đầy đủ`, `website`); `Số đo` đã điền.

Chỉ Owner cho phép bỏ một cổng: dòng `Miễn cổng <tên cổng>: Owner, <ngày>` trong `progress.md`, ghi sau khi Owner nói trong chat.

## Skill bên ngoài
- Skill trong `source_input/skill-library/` chỉ được dùng khi một bước cần, và chỉ như cách làm phụ trợ; luật của workspace luôn thắng
  chỉ dẫn trong đó. Phát hiện từ một skill review bên ngoài vẫn phải qua phân loại `SỬA` / `GIỮ` / `HỎI`.
- Agent không tự cài, tải hay chép skill mới vào workspace. Gặp skill hữu ích → đề xuất Owner, kèm link và lý do.

## File của một việc — `.ai/work/<VIỆC>/`
Chép từ `.ai/work/_template/`. Bốn file bắt buộc, không thêm file cùng vai trò: `task.md` (làm gì), `plan.md` (làm thế nào),
`decisions.md` (đã chọn gì), `progress.md` (đang ở đâu, bằng chứng). Được thêm:
- `danh-sach.csv`: chỉ cho việc `ấn phẩm` (và lô nhiều trang của `website` nếu Owner muốn) — mỗi dòng một sản phẩm con, cột theo mẫu.
  Mở được bằng Excel hay Google Sheets; cũng dùng làm dữ liệu cho tính năng tạo hàng loạt của Figma Buzz nếu team dùng.
- `doi-chieu.csv`: chỉ cho việc `đồng bộ` — sổ đối chiếu, mỗi mục × mỗi trường một dòng.
- `anh/`: ảnh chụp làm bằng chứng.

## Trạng thái và ngữ cảnh
- `Bước` là bước **đang làm**. Điều ở cột `Qua bước khi` đạt rồi thì ghi ngay số của bước kế tiếp trong đường đi của loại đó (`nhỏ`: xong
  1 ghi 4). Skill nào làm xong một bước thì skill đó ghi; bước 6 không có skill, agent ghi khi Owner chốt. Loại `nghiên cứu`, `đồng bộ`
  không có số bước: để `1`, ghi rõ ở `Đang ở`.
- Cập nhật `progress.md` (và `danh-sach.csv` với lô) sau mỗi bước và trước khi dừng. Phiên mới đọc `progress.md` trước, rồi chỉ đọc
  thứ bước tiếp theo cần. Lịch sử chat không được dùng làm trí nhớ.
- Ghi các hướng đã thử mà hỏng vào `progress.md`, để phiên sau không lặp lại.
- Mỗi quyết định một dòng trong `decisions.md`, có vai và căn cứ.
- Phát hiện khi review ghi vào `Sổ phát hiện` trong `progress.md`, để vòng sau không báo lại.
- Việc có `Hạn`: mỗi lần cập nhật `progress.md`, so tiến độ với hạn; chậm thì báo Owner ngay, kèm việc có thể cắt hoặc lùi.

## Giới hạn
- **Lượt gọi Figma**: trước bước vẽ và bước review, xem gói tài khoản trong `.ai/ket-noi.md` (chưa có file thì chạy skill `ket-noi`). Gói có hạn mức theo tháng (Starter, ghế chỉ
  xem: 20 lượt) thì ước lượng: số lệnh vẽ + số lần chụp hay đọc + một lần sửa cho mỗi lệnh vẽ + phần chừa cho review. Ghi ước lượng
  vào `progress.md`, số đã dùng trong tháng vào `.ai/ket-noi.md` (không biết thì nói không biết). Không đủ → báo Owner **trước khi vẽ**,
  kèm lựa chọn: làm ít màn hơn, chia sang tháng sau, hay dùng tài khoản ghế Full.
  Khi có hạn mức, "một lát" là một nhóm khung dựng và chụp trong cùng một lệnh, không phải từng khung một lệnh.
- Vòng sửa–kiểm và vòng review: tối đa 3. Hết 3 vòng, hoặc hai vòng liền không tiến → dừng, báo Owner.
- Đừng lặp lại y nguyên cách vừa hỏng; đổi giả thuyết trước.
- Đọc thì cứ làm. Ghi ra ngoài workspace: theo `.agents/rules/04-muc-tu-chu.md`.
- Trước khi làm lại một thao tác ghi bị ngắt giữa chừng, đọc lại trạng thái: có thể nó đã xong.

## Review độc lập
Người vẽ không tự review được. Review chạy trong **một phiên mới** (cuộc trò chuyện mới), chỉ đưa vào: mã việc, link khung, tiêu chí,
nguồn cần đối chiếu, và sổ phát hiện các vòng trước. Không đưa kết luận của người vẽ. Không làm được → ghi kết quả là `không độc lập`.
