# Sự thật về Orca — bảng lệnh đã đo (đo ngày 31/12/2026, Orca server 1.4.328)

Claude: **trước bước 2 và bước 5**, mở lại 4 trang dưới đây bằng WebFetch và so với bảng này. Lệch → theo trang chủ, nói người dùng: «tài liệu này ghi X, trang chủ hôm nay ghi Y».
Nguồn: https://orca.dev/docs/remote-servers · https://orca.dev/docs/mobile · https://orca.dev/docs/bots · https://orca.dev/docs/bots/connectors · https://orca.dev/docs/cli/automations · https://orca.dev/docs/install

Cột «Đo» : **Docker** = chạy thật trong Ubuntu 24.04 ngày 31/12 · **VPS** = 10X OS đo trên 2 VPS Ubuntu 30–31/12 · **chưa thử** = lấy từ trang chủ, chưa chạy.

## Lệnh trên VPS (chạy dưới người dùng `orca`, không phải root)
| Việc | Lệnh | Đo |
|---|---|---|
| Cài Orca server | `curl -fsSL https://github.com/stablyai/orca/releases/latest/download/install-orca-server.sh \| sh` — từ chối nếu là root («Refusing to run as root») | Docker |
| Lệnh chính | `~/.local/bin/orca-ide` (cần thêm vào PATH: `export PATH="$HOME/.local/bin:$PATH"`) | Docker |
| Bật dịch vụ 24/7 | `orca-ide serve service install --bind <IP-Tailscale> --pairing-address <IP-Tailscale> --refuse-public` (viết unit systemd người dùng `orca-serve.service`) | VPS; `--dry-run` Docker |
| Cần giữ sống sau khởi động lại | `loginctl enable-linger orca` (chạy bằng root) | VPS |
| `systemctl --user` qua su báo «Failed to connect to bus» | `export XDG_RUNTIME_DIR=/run/user/$(id -u) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u)/bus` | VPS |
| Dịch vụ đang chạy? | `systemctl --user is-active orca-serve` → `active` | VPS |
| Orca sẵn sàng? | `orca-ide status --json` → `"reachable": true` | Docker |
| Mã ghép máy tính | `orca-ide pair --rotate --address <IP-Tailscale>` → in `orca://pair?…` | Docker |
| Mã ghép điện thoại | `orca-ide pair --mobile --address <IP-Tailscale>` → QR + link | Docker |
| Ghép điện thoại khi không bật Tailscale | `orca-ide pair --mobile --relay` (cần `orca-ide auth login` trước) | chưa thử — trang /docs/remote-servers |
| Xem thiết bị đã ghép | `orca-ide pair devices` | Docker |
| Thu hồi thiết bị | `orca-ide pair revoke <id>` | chưa thử — trang /docs/remote-servers |
| Đăng nhập Orca Cloud | `orca-ide auth login` · xem: `orca-ide auth status` (chưa đăng nhập in «Not signed in.») | `status` Docker; `login` chưa thử |
| Thêm tài khoản Codex | `orca-ide account add --agent codex` | VPS |
| Xem tài khoản AI | `orca-ide account list` | Docker |
| Danh sách bot | `orca-ide bot list --json` | Docker |
| Lập lịch cho bot | `orca automations create --name "<tên lịch>" --bot "<tên bot>" --trigger "<cron>" --prompt "…"` (`--name` bắt buộc; thêm `--results-to owner` để kết quả về bạn) · `orca automations list` · `orca automations edit <id> --disabled` (thêm `--environment <tên server>` khi chạy từ máy tính đã ghép) | VPS (10X OS đo 30/12) |
| Claude chạy trên VPS | token từ `claude setup-token` (chạy trên MÁY TÍNH), đặt qua tệp `~/.config/systemd/user/orca-serve.service.d/claude-token.conf` với `[Service]` + `Environment=CLAUDE_CODE_OAUTH_TOKEN=…`, rồi `systemctl --user daemon-reload && systemctl --user restart orca-serve` | VPS (script `--dat-token-claude` làm sẵn, Docker thử bằng token giả) |

## Những điều đã kiểm
- Claude chạy bằng root **không bật được Full access** → luôn dùng người dùng `orca`. (VPS)
- Windows **không chạy được `orca serve`**; chỉ dùng app Windows để ghép vào server Linux. (10X OS kiểm; trang /docs/remote-servers: máy chủ là Linux x64/arm64, glibc 2.28+)
- Orca **không có lệnh đổi tên bot**; muốn tên khác phải tạo bot mới. (10X OS kiểm)
- Orca **không có connector Zalo**. Connector có: Telegram, Feishu/Lark, iMessage, Slack, Discord, GitHub, Linear, Google, Webhooks. (/docs/bots/connectors, 31/12)
- Orca **không có ô chọn topic** cho bot Telegram: bot trả lời khi được @nhắc, hoặc khi người trả lời tin của nó. Cần tắt Group Privacy (`/setprivacy` ở BotFather) hoặc cho bot làm admin nhóm. (giao diện Orca + /docs/bots/connectors)
- Mặc định **chỉ chủ** bot hỏi được bot. Thêm người ở **Who can ask**; yêu cầu của họ chạy bằng quyền của bạn trên máy của bạn. (/docs/bots)
- Telegram: bot không thấy tin của bot khác; tin dài quá ~4.000 ký tự có thể bị cắt/không gửi. (giới hạn của Telegram; 10X OS đo)

## Chỗ khác nhau giữa bản nháp hướng dẫn cũ và trang chủ hôm nay (31/12)
| Bản nháp cũ ghi | Trang chủ / đo thật hôm nay | Dùng |
|---|---|---|
| Menu «Settings → Remote hosts → Add server» | lệnh `pair` in «Settings → Remote Orca Servers → Add Server» | **Remote Orca Servers → Add Server** |
| `orca-ide pair --rotate --address` | trang chủ chỉ ghi `orca-ide pair --address` (dùng `orca`) | thêm `--rotate` để mã luôn mới |
| `orca bot create` tạo bot | `orca-ide bot create` chỉ **đề xuất** một thẻ trong chat để chủ bấm chấp nhận | tạo bằng nút trong app |
| Tạo bot: Bots → New bot | «sidebar → Bots → **+** → New bot → Start from scratch» (hoặc Browse templates) | theo trang chủ |
| Có tệp `SOUL.md` ở tab Files | **đúng, có thật**: trang chủ /docs/bots không nhắc nhưng đo thật trên Orca 1.4.327 (31/12): thư mục bot `~/.orca/bots/<tên>-<mã>/` có `AGENTS.md`, `CLAUDE.md`, `MEMORY.md`, `SOUL.md`, `bot.json`; bot đọc SOUL ở lượt kế | bản nháp đúng; mở bot → Files → SOUL.md, dán mẫu, lưu (xem `telegram.md` §SOUL) |
| Bot chọn topic để nghe | không có ô chọn topic | @nhắc bot |
| Automations là một tab | **đúng, có cả lệnh**: app → chọn bot → **Automations**; hoặc lệnh `orca automations create --name "<tên lịch>" --bot "<tên bot>" --trigger "<cron>" --prompt "…"` (`--name` bắt buộc; thêm `--results-to owner` để kết quả về bạn) (thêm `--environment <tên server>` khi chạy từ máy tính đã ghép), `orca automations list`, `orca automations edit <id> --disabled`. Trang /docs/bots còn nói tạo được qua chat với bot | cách chính: lệnh hoặc panel Automations; cách phụ: nhắn bot (xem `cos-ca-nhan/ban-tin-sang.md`) |
| Orca Mobile cần Android 7+ | trang /docs/mobile không nêu rõ mức Android tối thiểu | không hứa mức nào |
| Debian 10+ | trang /docs/remote-servers ghi Debian 10+; script này đòi Debian 11+ | Debian 11+ (an toàn hơn) |
