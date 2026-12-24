# Delux M600 Pro, M900, M900 Pro, M800 mini Pro – thêm Bluetooth và trang cài đặt

Dự án không chính thức cho chuột Delux M600 Pro (USB `1D57:FA72`, dongle `1D57:FA60`, chip BK3633, cảm biến PAW3395).

**Trang nạp và cài đặt:** https://kida7.github.io/delux-m600-pro/ (Chrome hoặc Edge trên máy tính)

## Tình trạng

| Phần | Đã kiểm tra | Chưa kiểm tra |
| --- | --- | --- |
| Firmware Bluetooth | Bản 27 trên chuột thật; ghép đôi được với Windows | Bản 28 (thêm đọc macro qua cáp và Bluetooth) mới chạy mô phỏng; hai khe Bluetooth, màu đèn và ghép lại khe cũ của bản mới nhất; dùng lâu dài, thời lượng pin |
| Nạp qua USB trên trang | Chuột thật trên Windows: về firmware gốc, rồi từ firmware gốc nạp lại bản Bluetooth | macOS, Linux |
| Cài đặt qua cáp | Chuột thật: đọc hết, đổi DPI và lưu | Từng chức năng của nút và cảm biến |
| Nạp qua Bluetooth | Chuột thật: gửi bản mới bằng công cụ riêng, chuột tự cài và kết nối lại | Nút nạp trên trang |
| Cài đặt qua Bluetooth | Mô phỏng | Chuột thật |
| Nạp dongle 2.4G | Dongle thật: nạp bằng công cụ riêng, đọc lại khớp; Windows thấy đủ phần cài đặt | Nút nạp trên trang |
| Cài đặt qua dongle | Chuột và dongle thật: đọc và ghi bằng công cụ riêng, cùng cách với trang | Lưu DPI, nút và cảm biến từ trang trong trình duyệt |
| Macro qua dongle | Chuột và dongle thật (dongle bản 25): đọc, sửa, lưu, đọc lại ngay trên trang | Bấm nút để chạy macro vừa lưu |
| Macro qua cáp, Bluetooth | Mô phỏng (cần chuột bản 28) | Chuột thật |

## Các chuột Delux khác chỉ có dongle (thử nghiệm)

**Chưa chạy trên chuột thật.** Các bản này làm từ firmware trong bộ cập nhật của hãng, mới kiểm tra bằng mô phỏng.

Cắm cáp, gạt chuột sang OFF (nếu có) rồi xem mã USB (Device Manager → Hardware Ids) để biết loại:

| Chuột | Mã USB khi cắm cáp | Firmware gốc nhận được | Trang này |
| --- | --- | --- | --- |
| M900 Pro 8K | `1D57:FA26` | 11.08 | Nạp được |
| M900 Pro 8K | `1D57:2250` | 11.01, 11.02 | Nạp được |
| M900 / M900 mini (loại chỉ có dongle) | `1D57:FA24` | 11.03, 11.05 | Nạp được |
| M800 mini Pro | `1D57:FA29` | 11.12 | Nạp được |
| M900 Pro 8K | `1D57:FA73` | chưa có | Chỉ lưu bản sao firmware, không ghi gì |

- Firmware gốc khác số trên thì trang không ghi. Có thể chạy bộ cập nhật của hãng để lên đúng số đó trước.
- Giữ riêng nút DPI hơn 1 giây: 2.4G → Bluetooth 1 → Bluetooth 2 → 2.4G. Thao tác này thay cho việc ghép lại dongle của firmware gốc.
- Chỉ nạp qua cáp USB. Dongle 8K (`1D57:FA65`) chưa dùng được với trang này.
- Trước khi nạp, trang tự lưu một bản sao firmware gốc. Giữ file này để quay về.

Không cần trang này: M800 mini, M800 mini Pro bản siêu nhẹ, M618 mini và M800 Ultra đã có Bluetooth sẵn.

Chưa làm được: M600, M600 Pro 1K (`1D57:FA71`), M600 3325, M800 Pro, M500 Pro, M300 Pro, M700 Pro. Chưa tìm thấy firmware nào của các con này để sửa, và có loại dùng chip khác. Kiểm tra hộp chuột trước: một số bản đã có Bluetooth sẵn.

## Dongle và công cụ Windows

Muốn chỉnh cài đặt qua dongle 2.4G thì nạp dongle một lần (mục Firmware, chọn Dongle 2.4G). Dongle và chuột có firmware riêng; trang tự nhận diện và không cho nạp nhầm.

Chuột hoặc dongle còn firmware gốc trên Windows cần chạy một lần công cụ nhỏ tải từ trang, vì firmware gốc khai báo lệnh theo kiểu Windows không cho trình duyệt thấy. Từ lần sau thì không cần nữa.

Chuột đã ghép đôi Bluetooth từ trước bản 26: sau khi nạp, hãy xóa chuột trong cài đặt Bluetooth của Windows rồi ghép lại một lần. Windows nhớ khai báo cũ nên trang chưa thấy phần cài đặt cho tới khi ghép lại.

## Macro

Mục Macro ghi lại phím và nút chuột bạn bấm, hoặc thêm từng thao tác bằng tay, tối đa 50 thao tác cho mỗi nút (trừ chuột trái). Macro nằm trong chuột nên chạy được trên máy khác. Dùng qua dongle cần dongle bản 25; dùng qua cáp hoặc Bluetooth cần chuột bản 28.

## Tần số quét

Dongle và chuột kết nối ở USB full-speed, chu kỳ hỏi 1 ms, nên máy tính nhận tối đa 1000 lần/giây dù chọn 2K, 4K hay 8K.

## Rủi ro

- Nạp firmware có thể làm hỏng chuột và làm mất bảo hành. Bạn tự chịu rủi ro.
- Trang chỉ ghi khi nhận ra đúng firmware gốc hoặc một bản của dự án này, và không ghi vào bộ nạp của chuột. Nếu đang nạp mà đứt giữa chừng, cắm lại cáp rồi làm lại từ bước 2.
- Firmware gốc được lưu một bản sao trước khi ghi. Dùng nút "Về firmware gốc" để quay lại.

## Dùng Bluetooth

- Bấm ngắn nút PR: đổi tần số quét, như cũ (khi dùng 2.4G).
- Giữ PR 1 giây rồi nhả: 2.4G (xanh lá) → Bluetooth 1 (xanh dương) → Bluetooth 2 (tím) → 2.4G.
- Đang ở Bluetooth, giữ PR hơn 2,5 giây: ghép lại với máy khác.
- Đèn nháy khi chờ ghép. Sau 2 phút không ai kết nối, chuột về 2.4G.

Repo này chỉ chứa trang đã đóng gói. File firmware phần lớn là của Delux, đã được sửa; dự án không liên quan tới Delux.

## Ảnh và font

Ảnh chuột là ảnh sản phẩm của Delux (lấy qua EloShapes, HiTech.mn và deluxworld.com), bản quyền thuộc chủ sở hữu, chỉ dùng để nhận ra đúng model. Font Be Vietnam Pro và Saira dùng giấy phép SIL OFL, kèm trong `font/`.
