# Lỗi hay gặp và cách sửa

Dòng 1–10 lấy từ bản đo ngày 30–31/12 trên hai VPS; dòng 11–16 thêm khi thử trong Docker và đối chiếu trang chủ Orca ngày 31/12.

| # | Thấy | Vì | Sửa |
|---|---|---|---|
| 1 | Script cài Orca báo «Refusing to run as root» | đang là root | `cai-orca.sh` tự chạy dưới người dùng `orca`; chạy tay thì `su - orca` rồi chạy lại |
| 2 | `systemctl --user` báo «Failed to connect to bus» | thiếu biến phiên khi vào bằng su | `export XDG_RUNTIME_DIR=/run/user/$(id -u) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u)/bus` |
| 3 | App ghép xong nhưng Disconnected | Tailscale máy tính tắt, hoặc VPS đổi IP Tailscale | bật Tailscale; chạy lại `cai-orca.sh` (nó cài lại dịch vụ với IP đúng) |
| 4 | Điện thoại quét QR không nối | khác tài khoản Tailscale, hoặc chưa bật Tailscale | cùng tài khoản + bật công tắc; hoặc làm đường relay (`dien-thoai.md`) |
| 5 | Claude báo không bật được Full access | chạy bằng root | dùng người dùng `orca`; ở Settings → Agents chọn «Approve for me» |
| 6 | Bot không trả lời trên Telegram | người hỏi chưa trong Who can ask; hoặc quên @nhắc; hoặc Group Privacy còn bật | thêm người; @nhắc đúng bot; `/setprivacy` → Disable; gỡ bot rồi thêm lại vào nhóm |
| 7 | Bot trả lời nhưng tin không tới | tin quá ~4.000 ký tự, hoặc bot chưa là admin nhóm | làm bot admin; bảo bot báo ngắn |
| 8 | Tạo bot bằng lệnh không ra bot | chưa `orca-ide auth login`; lệnh `bot create` chỉ **đề xuất** thẻ cho chủ chấp nhận | đăng nhập Orca Cloud; tạo bot bằng nút trong app |
| 9 | Mã ghép in ra giống lần trước | mã chưa dùng được tái sử dụng | thêm `--rotate` (script `--ma` đã có) |
| 10 | Sau khởi động lại VPS bot chết | thiếu linger | `loginctl enable-linger orca` (bằng root) |
| 11 | Script dừng ở «RAM chỉ có … MB» | mua gói 2 GB | nâng lên KVM 2 (8 GB); tối thiểu 4 GB |
| 12 | Script dừng ở bước Tailscale «Hết 600 giây» | chưa mở link đăng nhập kịp | dán lại dòng cài, mở link mới ngay, bấm Connect |
| 13 | `curl: (6) Could not resolve host` | VPS tạm mất mạng/DNS | chờ 1 phút, dán lại; vẫn lỗi: `ping -c2 1.1.1.1`, nhắn hỗ trợ Hostinger |
| 14 | `orca-ide: command not found` khi tự gõ dưới `orca` | PATH chưa có `~/.local/bin` | `export PATH="$HOME/.local/bin:$PATH"` (script đã đặt sẵn khi chạy lệnh giùm) |
| 15 | `... --kiem` ghi «Orca chưa chạy» | dịch vụ chưa lên | `su - orca`, `systemctl --user status orca-serve`; xem nhật ký: `journalctl --user -u orca-serve -n 30 --no-pager` |
| 16 | Dán token Claude báo «không giống token» | dán cả khoảng trắng/xuống dòng hoặc dán nhầm mã Orca | lấy lại token bằng `claude setup-token` trên máy tính, copy đúng một dòng |
| 17 | Chạy lại dòng cài, mã ghép cũ mất hiệu lực | mỗi lần chạy sinh mã mới (`--rotate`) | bình thường; dùng mã mới nhất; thiết bị đã ghép **không** mất |
| 18 | Windows muốn làm server | Orca chỉ chạy server trên Linux | dùng VPS Linux; Windows chỉ cài app để ghép |
