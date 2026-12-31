# Tự dựng Orca để vận hành kênh — hướng dẫn cho đối tác và học viên (bản 1 · 31/12/2026)

> Đọc hết một lượt trước khi làm. Mỗi mục có **Kiểm** ở cuối: không qua Kiểm thì chưa sang mục sau.
> Mọi mã ghép, mật khẩu, khoá: **đưa qua tệp hoặc đọc trực tiếp, không dán vào nhóm chat**.
> Nguồn chính thức: https://orca.dev/docs/remote-servers · /docs/mobile · /docs/bots · /docs/install. Đo thật trên hai VPS Ubuntu ngày 30–31/12/2026.

## 0 · Bức tranh: 4 thứ, 1 chỗ chạy
| Thứ | Ở đâu | Làm gì |
|---|---|---|
| **Orca server** | VPS Linux của bạn, chạy 24/7 | nơi bot sống, chạy Claude/Codex, nhận lịch, nhận Telegram |
| **Orca app** | máy tính của bạn (Mac/Windows/Linux) | màn hình điều khiển: tạo bot, sửa SOUL, xem Files, mở terminal lên VPS |
| **Orca Mobile** | điện thoại (iOS/Android) | xem chat bot, duyệt, mở terminal khi xa máy |
| **Tailscale** | cài trên cả 3 (VPS, máy tính, điện thoại), cùng một tài khoản | mạng riêng nối 3 thiết bị, không mở cổng ra Internet |
Nguyên tắc: **chỉ VPS chạy việc**. Máy tính và điện thoại chỉ là cửa sổ nhìn vào. Tắt máy tính, bot vẫn chạy.

Chuẩn bị trước (đủ mới bắt đầu):
- VPS Ubuntu 22.04+ (Debian 10+ cũng được), ≥ 4 CPU, ≥ 8 GB RAM, ≥ 40 GB đĩa, có IP và quyền root.
- Tài khoản Tailscale (miễn phí, đăng ký bằng Google/GitHub tại https://login.tailscale.com).
- Tài khoản AI **của bạn**: Claude (gói có Claude Code) và/hoặc ChatGPT (gói có Codex). Bạn trả tiền này.
- Tài khoản Orca (đăng ký trong app, cần để tạo bot và dùng relay điện thoại).
- Telegram: nhóm riêng của đội bạn, bật Topics.

## 1 · Tailscale trên 3 thiết bị (làm đầu tiên)
1. **Máy tính:** tải https://tailscale.com/download, cài, đăng nhập. Thấy biểu tượng Tailscale «Connected».
2. **Điện thoại:** App Store / Google Play «Tailscale», cài, đăng nhập **cùng tài khoản**, bật công tắc.
3. **VPS:** ssh vào root rồi chạy:
   ```
   curl -fsSL https://tailscale.com/install.sh | sh
   tailscale up
   ```
   Lệnh in một đường link. Mở link trên máy tính, đăng nhập cùng tài khoản, bấm Connect.
4. Lấy IP Tailscale của VPS (dạng `100.x.x.x`):
   ```
   tailscale ip -4
   ```
**Kiểm:** trên máy tính mở Terminal/PowerShell, `ping 100.x.x.x` (IP VPS) có trả lời. Trên điện thoại, app Tailscale liệt kê VPS màu xanh.

## 2 · Orca server trên VPS
Làm bằng root qua ssh. Chép từng khối, chờ xong mới khối kế.

**2.1 Tạo user riêng** (Orca từ chối chạy root; chạy root còn làm Claude không bật được Full access):
```
adduser --disabled-password --gecos "" orca
loginctl enable-linger orca
timedatectl set-timezone Asia/Ho_Chi_Minh
```
**2.2 Cài Node, Claude Code, Codex (toàn máy):**
```
curl -fsSL https://deb.nodesource.com/setup_22.x | bash - && apt-get install -y nodejs
npm install -g @anthropic-ai/claude-code @openai/codex
```
**2.3 Cài Orca server dưới user orca:**
```
su - orca
curl -fsSL https://github.com/stablyai/orca/releases/latest/download/install-orca-server.sh | sh
export PATH="$HOME/.local/bin:$PATH"
orca-ide serve service install --bind 100.x.x.x --pairing-address 100.x.x.x --refuse-public
systemctl --user status orca-serve
```
Thay `100.x.x.x` bằng IP Tailscale của VPS ở mục 1. Dòng `--refuse-public` chặn Orca lắng nghe trên IP công khai.
Nếu `systemctl --user` báo lỗi bus: chạy trước
```
export XDG_RUNTIME_DIR=/run/user/$(id -u) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u)/bus
```
**2.4 Đăng nhập AI trên VPS (vẫn user orca):**
- Claude: trên **máy tính của bạn** chạy `claude setup-token`, đăng nhập, chép token dài. Trên VPS tạo tệp
  ```
  mkdir -p ~/.config/systemd/user/orca-serve.service.d
  printf '[Service]\nEnvironment=CLAUDE_CODE_OAUTH_TOKEN=<dán token>\n' > ~/.config/systemd/user/orca-serve.service.d/claude-token.conf
  systemctl --user daemon-reload && systemctl --user restart orca-serve
  ```
- Codex: `orca-ide account add --agent codex` in mã thiết bị. Mở https://auth.openai.com/codex/device trên máy tính, dán mã.
- Orca Cloud (cần để tạo bot): `orca-ide auth login`, làm theo link.
**Kiểm:** `systemctl --user is-active orca-serve` in `active`. `orca-ide account list` thấy Claude và/hoặc Codex.

## 3 · Orca app trên máy tính, ghép vào VPS
1. Tải Orca app: https://orca.dev (Mac, Windows, Linux). Cài, mở, đăng nhập tài khoản Orca.
2. Trên VPS (user orca) sinh mã ghép:
   ```
   orca-ide pair --rotate --address 100.x.x.x
   ```
   In một dòng `orca://pair?...`. Dòng này **là chìa khoá vào máy**, đừng gửi qua chat; chép vào tệp riêng hoặc đọc trên màn hình ssh.
3. Orca app → **Settings → Remote hosts → Add server**, dán dòng trên, đặt tên (ví dụ `vps-kenh`), Add. Trạng thái Connected.
4. Thêm người thứ hai trong đội: lặp bước 2 với `--rotate` (mã mới), người đó làm bước 3. Xem thiết bị đã ghép: `orca-ide pair devices`. Thu hồi: `orca-ide pair revoke <id>`.
Windows: app ghép server Linux bình thường. Chỉ không dùng được Windows **làm server**.
**Kiểm:** cột trái Orca app hiện nhóm `vps-kenh`; mở **New terminal** trên host đó, gõ `hostname` ra tên VPS.

## 4 · Orca Mobile trên điện thoại
1. Cài **Orca IDE**: iOS https://apps.apple.com/app/orca-ide/id6766130217 · Android https://play.google.com/store/apps/details?id=dev.orca.app (Android 7+).
2. Điện thoại đang bật Tailscale (mục 1). Trên VPS (user orca) sinh mã cho điện thoại:
   ```
   orca-ide pair --mobile --address 100.x.x.x
   ```
   In QR + link. Mở app trên điện thoại → Pair → quét QR (hoặc dán link).
3. Muốn dùng khi **không bật Tailscale** (4G, mạng lạ): thêm `--relay`. Cần VPS đã `orca-ide auth login` ở 2.4. Tin đi qua relay của Orca, mã hoá đầu cuối.
4. Điện thoại làm được: chat với bot, đọc báo cáo, bấm duyệt, mở terminal lên VPS, xem tệp. Không chạy gì trên điện thoại.
**Kiểm:** app điện thoại thấy host, mở được chat của một bot (sau mục 5). Tắt Wi-Fi, bật 4G: còn vào được chỉ khi đã làm bước 3.

## 5 · Tạo bot và nối Telegram
**5.1 Ba bot** cho một đội kênh (chép theo bản đã chạy):
| Bot | Hãng | Việc | Cấm |
|---|---|---|---|
| Điều phối kênh | Claude | nhận tin đội, chia việc, giữ «Cần người gật», ghi danh mục kênh + TRANG-THAI, báo 21:00 và thứ Hai | tự quyết mở/đóng kênh, tiền, đăng |
| Sản xuất | Claude | kịch bản → storyboard → giọng → hình → phiếu render → gói đăng | đăng, tự chấm đạt |
| QC kênh | Codex (khác hãng) | chấm 100 điểm, DAT ≥ 80 và không lỗi cứng | viết lại, sửa tệp |
Tạo: Orca app → chọn host VPS → **Bots → New bot**, đặt tên, chọn Agent (Claude/Codex). Mỗi bot có tệp `SOUL.md` (tab Files): mục đích · đọc gì · làm gì · báo gì · **Never** (những việc cấm). Giữ khối Never tới khi bot qua bộ câu thử.
Claude trên VPS: **Settings → Agents → host → Claude → Permissions «Approve for me»**.

**5.2 Telegram:** mỗi bot Orca ↔ một bot Telegram riêng.
1. Telegram → @BotFather → `/newbot`, lấy token (3 lần cho 3 bot). Token là bí mật.
2. Tạo nhóm đội, bật **Topics**, tạo 4 topic: **Báo cáo · Duyệt · Hỏi bot · Nhật ký bot**. Thêm 3 bot vào nhóm làm admin.
3. Orca app → bot → **Connectors → Add → Telegram → Use a BotFather token**, dán token, Connect, nhắn `/start` cho bot. Chọn topic bot nghe: Điều phối nghe Hỏi bot + Duyệt + General; Sản xuất và QC nghe Nhật ký bot.
4. Tab **People** của bot: thêm người trong đội vào «Who can ask». Người ngoài danh sách bot không trả lời.
**5.3 Lịch:** bot Điều phối → **Automations**: 21:00 «một dòng cuối ngày mỗi kênh» · thứ Hai 07:30 «báo tuần». Kết quả đẩy vào topic Báo cáo.
**Kiểm:** gửi «bạn đang quản lý kênh nào?» vào topic Hỏi bot, Điều phối trả lời trong 1 phút. Gửi một bài kịch bản ngắn vào Nhật ký bot gắn QC, nhận điểm.

## 6 · Khoá, dữ liệu, an toàn
- Khoá API (giọng, YouTube Data API, Modal…) đặt ở VPS: `mkdir -p ~/.config/khoa && chmod 700 ~/.config/khoa`, mỗi khoá một tệp, `chmod 600`. Bot đọc bằng `cat`, không in ra chat. Nhập bằng **New terminal** trong Orca app, không qua Telegram.
- Dữ liệu kênh ở `~/kenh/`: `danh-muc-kenh.csv` · `ho-so/<kenh>/` · `TRANG-THAI.md` · `hang-render/{cho,xong}` · `TIEU-CHI-QC.md`. Chỉ bot Điều phối ghi CSV và TRANG-THAI.
- Sau khi vào được bằng khoá ssh, tắt đăng nhập root bằng mật khẩu: trong `/etc/ssh/sshd_config` đặt `PasswordAuthentication no`, `systemctl restart ssh`.
- Mất điện thoại/máy: `orca-ide pair devices` rồi `revoke`. Đổi token BotFather bằng `/revoke` ở BotFather.
- Render video: VPS không render. Dùng Modal (phiếu từ `hang-render/cho/`) hoặc máy Windows/Mac của bạn kéo phiếu về dựng.

## 7 · Mười lỗi hay gặp
| Thấy | Vì | Sửa |
|---|---|---|
| Script cài báo «refuses to run as root» | đang là root | `su - orca` rồi chạy lại |
| `systemctl --user` lỗi «Failed to connect to bus» | thiếu biến phiên | export XDG_RUNTIME_DIR + DBUS (mục 2.3) |
| App ghép xong nhưng Disconnected | VPS bind IP cũ hoặc Tailscale máy tính tắt | bật Tailscale; `orca-ide serve service install --force` với IP đúng |
| Điện thoại quét QR không nối | khác tailnet hoặc không bật Tailscale | cùng tài khoản Tailscale, hoặc sinh lại mã với `--relay` |
| Claude báo không bật Full access | chạy root | dùng user orca; đặt «Approve for me» |
| Bot không trả lời trên Telegram | người hỏi không trong Who can ask, hoặc bot nghe sai topic | tab People; Connectors chọn lại topic |
| Bot trả lời nhưng không thấy tin | tin > 4.000 ký tự hoặc bot không là admin nhóm | làm bot admin; bảo bot trả ngắn |
| `orca bot create` không ra bot | chưa `orca-ide auth login` | đăng nhập Orca Cloud trên VPS |
| Mã ghép in ra giống lần trước | mã chưa dùng được tái sử dụng | thêm `--rotate` |
| Sau reboot VPS bot chết | thiếu linger | `loginctl enable-linger orca` |

## 8 · Thứ tự làm trong một buổi (≈ 2 giờ)
1. Tailscale 3 thiết bị (20 phút) → 2. Orca server + AI (40 phút) → 3. Ghép app máy tính (5 phút) → 4. Ghép điện thoại (5 phút) → 5. Ba bot + Telegram (40 phút) → 6. Khoá, tắt mật khẩu ssh (10 phút) → chạy bộ câu thử.
Kẹt ở đâu: chụp màn hình lỗi + ghi đang ở mục nào, gửi vào topic Hỏi bot của đội 10X OS kèm chữ «setup».
