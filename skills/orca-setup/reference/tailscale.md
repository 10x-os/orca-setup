# Tailscale — nối 3 thiết bị (bước 3)

Tailscale là một «đường hầm riêng» nối VPS, máy tính, điện thoại. VPS **không mở cổng ra Internet**; chỉ ba thiết bị đăng nhập **cùng một tài khoản Tailscale** mới thấy nhau.

Tài khoản: https://login.tailscale.com (miễn phí, đăng ký bằng Google/GitHub/Microsoft). Dùng **một** tài khoản cho cả 3.

## Thứ tự
1. **VPS:** script `cai-orca.sh` tự cài Tailscale và in một link đăng nhập (khung chữ rõ ràng). Mở link đó trên điện thoại hoặc máy tính, đăng nhập, bấm **Connect**. Script chờ tối đa 10 phút rồi tự đi tiếp.
2. **Máy tính:** tải https://tailscale.com/download (Mac, Windows, Linux), cài, đăng nhập **cùng tài khoản**. Thấy biểu tượng «Connected».
3. **Điện thoại:** App Store / Google Play, tìm «Tailscale», cài, đăng nhập **cùng tài khoản**, bật công tắc.

> 📸 **[ẢNH 8]** Link đăng nhập Tailscale in trong terminal của VPS — khoanh đỏ link (che nửa cuối link).
> 📸 **[ẢNH 9]** Trang đăng nhập Tailscale trên điện thoại — khoanh đỏ nút Connect.
> 📸 **[ẢNH 10]** Trang https://login.tailscale.com/admin/machines — khoanh đỏ 3 thiết bị đều «Connected».

## IP của VPS
Dạng `100.x.x.x`. Script tự lấy. Tự xem: trên VPS gõ `tailscale ip -4`.

## Kiểm
- Trên **máy tính** mở Terminal/PowerShell: `ping 100.x.x.x` (IP của VPS) có trả lời.
- App Tailscale trên **điện thoại** liệt kê VPS màu xanh.
- Trên VPS: `tailscale status` thấy cả 3 thiết bị.
Hỏi người dùng kết quả cả ba dòng; thiếu một dòng chưa sang bước 4.

## Hay gặp
- Hai thiết bị khác tài khoản → không thấy nhau. Đăng xuất, đăng nhập lại đúng tài khoản.
- Ping không thông dù «Connected»: tắt VPN khác trên máy tính, thử lại.
- Đổi tài khoản Tailscale của VPS: `tailscale logout` rồi `tailscale up`, **sau đó** chạy lại `cai-orca.sh` để Orca nghe đúng IP mới.
- Chưa thử trong Docker (Docker không có mạng ảo): bước `tailscale up` chưa được thử trên VPS thật ở bản này.
