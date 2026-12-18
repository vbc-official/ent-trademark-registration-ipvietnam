---
name: ent-trademark-registration-ipvietnam
description: >-
  Kích hoạt khi: Doanh nghiệp mới ra mắt thương hiệu, logo, tên sản phẩm và muốn đăng ký độc quyền nhãn hiệu tại Việt Nam. Hướng dẫn tra cứu khả năng bảo hộ, phân nhóm hàng hóa/dịch vụ theo Bảng phân loại Nice, chuẩn bị mẫu nhãn hiệu và nộp đơn đăng ký bảo hộ nhãn hiệu tại Cục Sở hữu trí tuệ Việt Nam. Đầu ra: Báo cáo tra cứu sơ bộ và đánh giá khả năng bảo hộ nhãn hiệu.
---

# Đăng ký bảo hộ Nhãn hiệu tại Cục Sở hữu trí tuệ

> **Nhóm chuyên môn:** Pháp lý Doanh nghiệp & Đăng ký Kinh doanh | **Repository:** `vbc-official/ent-trademark-registration-ipvietnam`

## 1. Khi nào kích hoạt
- Doanh nghiệp mới ra mắt thương hiệu, logo, tên sản phẩm và muốn đăng ký độc quyền nhãn hiệu tại Việt Nam.
- Cần kiểm tra nhãn hiệu dự kiến có bị trùng hoặc tương tự gây nhầm lẫn với nhãn hiệu đã nộp trước đó hay không.
- Cần chuẩn bị hồ sơ nộp đơn trực tuyến qua Cổng dịch vụ công Cục Sở hữu trí tuệ (hoặc trực tiếp) và theo dõi tiến trình thẩm định.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Luật Sở hữu trí tuệ số 50/2005/QH11 (được sửa đổi, bổ sung năm 2009, 2019 và 2022).
- Nghị định 65/2023/NĐ-CP quy định chi tiết một số điều và biện pháp thi hành Luật Sở hữu trí tuệ về sở hữu công nghiệp.
- Bảng phân loại quốc tế về hàng hóa và dịch vụ (Bảng phân loại Nice phiên bản hiện hành) và Thông tư 23/2023/TT-BKHCN.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Mẫu nhãn hiệu** | File ảnh logo/chữ (kích thước chuẩn 8x8cm, rõ nét), mô tả màu sắc, ý nghĩa chữ/hình và phần từ ngữ không yêu cầu bảo hộ riêng (nếu có). |
| **Danh mục sản phẩm/dịch vụ** | Liệt kê chi tiết các sản phẩm, dịch vụ thực tế sẽ gắn nhãn hiệu để áp nhóm theo Bảng phân loại Nice (nhóm 1 đến 45). |
| **Thông tin Chủ đơn** | Tên đầy đủ, địa chỉ trên ĐKKD (hoặc CCCD nếu cá nhân đứng tên), email và số điện thoại. |
| **Quyền ưu tiên (nếu có)** | Thông tin đơn đầu tiên đã nộp ở nước ngoài trong vòng 6 tháng gần nhất (nếu yêu cầu hưởng quyền ưu tiên). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Phân nhóm Nice và tra cứu khả năng phân biệt của nhãn hiệu
  - Phân loại danh mục hàng hóa/dịch vụ vào đúng các nhóm từ 01 đến 45 theo Bảng phân loại Nice.
  - Tra cứu sơ bộ và tra cứu đối chứng trên Thư viện số WIPO Publish / IPVN của Cục SHTT để đánh giá rủi ro trùng hoặc tương tự gây nhầm lẫn.

### Bước 2: Tinh chỉnh mẫu nhãn hiệu và loại trừ yếu tố mô tả
  - Loại bỏ các dấu hiệu mang tính mô tả trực tiếp sản phẩm/dịch vụ, dấu hiệu địa danh hoặc dấu hiệu bị cấm (quốc kỳ, quốc huy).
  - Xác định rõ các thành phần không bảo hộ riêng (như 'Group', 'Viet Nam', 'Cafe', 'Organic') để tránh bị từ chối.

### Bước 3: Chuẩn bị Tờ khai và nộp đơn đăng ký nhãn hiệu
  - Soạn Tờ khai đăng ký nhãn hiệu theo Mẫu số 08 Phụ lục I Nghị định 65/2023/NĐ-CP.
  - Gắn mẫu nhãn hiệu đúng kích thước quy định (tối đa 80mm x 80mm, tối thiểu 8mm x 8mm), nộp đơn và đóng lệ phí quốc gia (tính theo số nhóm và số sản phẩm vượt quá 6 sản phẩm/nhóm).

### Bước 4: Theo dõi Thẩm định hình thức (1 tháng) và Công bố đơn (2 tháng)
  - Nhận Thông báo chấp nhận đơn hợp lệ về mặt hình thức (thường sau 01 tháng kể từ ngày nộp đơn).
  - Theo dõi công bố đơn trên Công báo Sở hữu công nghiệp (trong vòng 02 tháng kể từ ngày chấp nhận đơn hợp lệ).

### Bước 5: Theo dõi Thẩm định nội dung (9-12 tháng+) và Cấp Giấy chứng nhận
  - Theo dõi thông báo kết quả thẩm định nội dung; nếu có dự định từ chối, chuẩn bị văn bản giải trình/khiếu nại trong thời hạn quy định.
  - Nộp lệ phí cấp văn bằng và nhận Giấy chứng nhận đăng ký nhãn hiệu (thời hạn bảo hộ 10 năm kể từ ngày nộp đơn, có thể gia hạn nhiều lần).

## 5. Công thức & Quy tắc kiểm soát
- Nguyên tắc nộp đơn đầu tiên (First-to-file): Quyền sở hữu thuộc về người nộp đơn hợp lệ có ngày nộp đơn (hoặc ngày ưu tiên) sớm nhất.
- Thời hạn bảo hộ: Giấy chứng nhận đăng ký nhãn hiệu có hiệu lực từ ngày cấp đến hết 10 năm kể từ ngày nộp đơn, có thể gia hạn liên tiếp nhiều lần, mỗi lần 10 năm.
- Nghĩa vụ sử dụng: Nhãn hiệu không được sử dụng liên tục trong 05 năm không có lý do chính đáng có thể bị bên thứ ba yêu cầu chấm dứt hiệu lực.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Nộp đơn ngay mà không tra cứu trước, mất 12-18 tháng chờ đợi rồi bị từ chối do trùng với nhãn hiệu đã đăng ký trước.
- [!] Nhầm lẫn giữa việc đăng ký Tên doanh nghiệp trên ĐKKD với đăng ký Nhãn hiệu độc quyền tại Cục SHTT.
- [!] Đăng ký bao vây quá ít nhóm hoặc chọn sai nhóm Nice so với sản phẩm kinh doanh thực tế (ví dụ: bán lẻ dùng nhóm 35 nhưng sản xuất hàng hóa lại ở nhóm khác).

### Checklist đầu ra bắt buộc
- [ ] Báo cáo tra cứu sơ bộ và đánh giá khả năng bảo hộ nhãn hiệu.
- [ ] Bảng phân nhóm hàng hóa/dịch vụ chuẩn theo Bảng phân loại Nice.
- [ ] Tờ khai đăng ký nhãn hiệu hoàn chỉnh (Mẫu 08 NĐ 65/2023/NĐ-CP) kèm mẫu nhãn.
- [ ] Bảng theo dõi lộ trình thẩm định đơn và mốc thời gian nộp phí cấp văn bằng.
