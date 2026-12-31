# Khoá API và an toàn (bước 8)

## Luật vàng
Mã ghép, token, mật khẩu, khoá API: **chỉ dán vào terminal hoặc app Orca**. Không dán vào nhóm Telegram, không gửi cho Claude trong chat, không chụp màn hình đăng đi. Claude (skill) **không bao giờ** xin người dùng gửi token cho mình.

## Thư mục khoá trên VPS
Mở **New terminal** trong Orca app (host VPS), dưới người dùng `orca`:
```
mkdir -p ~/.config/khoa && chmod 700 ~/.config/khoa
```
Mỗi khoá một tệp, quyền 600. Gõ khoá ẩn, không để lại lịch sử lệnh:
```
read -rs KHOA && printf '%s' "$KHOA" > ~/.config/khoa/ten-khoa && chmod 600 ~/.config/khoa/ten-khoa && unset KHOA
```
(Gõ lệnh, dán khoá — màn hình không hiện chữ — bấm Enter.) Bot đọc bằng `cat ~/.config/khoa/ten-khoa`, **không in nội dung ra chat**. Khoá nào cần tuỳ mẫu bot: giọng đọc, YouTube Data API, công cụ đăng bài…

## Tắt đăng nhập root bằng mật khẩu (sau khi vào được bằng khoá ssh)
Chỉ làm khi bạn đã vào được VPS bằng khoá ssh hoặc bằng Browser terminal của Hostinger và biết cách quay lại. Làm sai có thể tự khoá mình bên ngoài.
1. Mở `/etc/ssh/sshd_config` (`nano /etc/ssh/sshd_config`), tìm `PasswordAuthentication`, đặt `PasswordAuthentication no`.
2. `systemctl restart ssh`.
3. Mở một cửa sổ ssh MỚI thử vào bằng khoá; vào được mới đóng cửa sổ cũ.
Orca chỉ nghe trên IP Tailscale (`--refuse-public`), nên bước này là lớp bảo vệ thêm cho chính VPS.

## Thu hồi
| Chuyện | Làm |
|---|---|
| Mất điện thoại hoặc máy tính | VPS: `su - orca` → `orca-ide pair devices` → `orca-ide pair revoke <id>`; đăng xuất thiết bị trong trang admin Tailscale |
| Lộ mã ghép | `orca-ide pair --rotate --address <IP-Tailscale>` (mã cũ chưa dùng bị thay) rồi thu hồi thiết bị lạ |
| Lộ token bot Telegram | BotFather → `/revoke` → chọn bot → dán token mới vào Connectors |
| Lộ token Claude | chạy lại `claude setup-token` trên máy tính để lấy token mới, dán bằng `... --dat-token-claude` |
| Lộ khoá API | vào trang nhà cung cấp, thu hồi khoá, tạo khoá mới, ghi đè tệp trong `~/.config/khoa/` |

## Dữ liệu và tiền
- Khoá ghi ở một nơi (thư mục khoá). Không nhét khoá vào tệp SOUL hay vào repo.
- Nhật ký cài đặt `/var/log/cai-orca.log` **không** chứa mã ghép, token, link đăng nhập.
- Bật nhắc gia hạn VPS trong Hostinger: VPS hết hạn là bot chết.
