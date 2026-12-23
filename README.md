# Delux M600 Pro – thêm Bluetooth và trang cài đặt

Dự án không chính thức cho chuột Delux M600 Pro (USB `1D57:FA72`, dongle `1D57:FA60`, chip BK3633, cảm biến PAW3395).

**Trang nạp và cài đặt:** https://kida7.github.io/delux-m600-pro/ (Chrome hoặc Edge trên máy tính)

## Tình trạng

| Phần | Đã kiểm tra | Chưa kiểm tra |
| --- | --- | --- |
| Firmware Bluetooth | Nạp vào chuột thật bằng công cụ riêng, đọc lại khớp; ghép đôi được với Windows | Hai khe Bluetooth và thứ tự màu đèn của bản mới nhất; dùng lâu dài, thời lượng pin |
| Nạp qua USB trên trang | Chuột giả lập, có mất gói | Chuột thật |
| Nạp qua Bluetooth | Mới đọc mã firmware | Chuột thật |
| Cài đặt (DPI, nút, tần số, ngủ) | Đọc và ghi đúng định dạng này trên chuột thật qua cáp; trang thử với chuột giả lập | Trang với chuột thật; qua dongle |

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
