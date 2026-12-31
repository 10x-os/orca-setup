# Thử thật trong Docker — vé 3112 (31/12/2026)

**Cây đo:** worktree `orca-setup-skill-3112`, nhánh `lam/orca-setup-skill-3112`, tệp `cai-orca.sh` ở commit cuối của nhánh (xem `git log -- cai-orca.sh`).
**Máy thử:** Docker `ubuntu:24.04` (amd64, Ubuntu 24.04.5), RAM 3.985 MB, đĩa trống ~25 GB, **không có systemd**. Chỉ thêm `curl` và `ca-certificates` trước khi chạy (VPS Hostinger có sẵn).
**Lệnh:** mỗi lần chạy là `docker exec -i -e CAI_ORCA_KHONG_SYSTEMD=1 <container> bash < cai-orca.sh` (giống `curl … | bash`: tệp đi vào stdin của bash).
**Lint:** `bash -n cai-orca.sh` qua · `shellcheck` (bản stable trong Docker) không lỗi mức error/warning, không còn ghi chú nào (rc=0, đo ở commit cuối).

## Chỗ bỏ qua / chưa thử — đọc trước
| Chưa thử | Vì | Cần thử ở đâu |
|---|---|---|
| **Bước Tailscale** (`tailscale up`, link đăng nhập, vòng chờ 10 phút) | Docker không có mạng ảo / tailscaled. Bước **cài** Tailscale (`install.sh`) đã chạy được; `tailscale up` bị bỏ qua, dùng IP giả `100.64.0.1` | VPS thật, ở vé cài Khoa Chu |
| **systemd thật**: `loginctl enable-linger`, `systemctl --user enable --now orca-serve`, `is-active`, chờ `user@UID.service` | Docker không chạy systemd. Với `CAI_ORCA_KHONG_SYSTEMD=1`, script chỉ chạy `orca-ide serve service install … --dry-run` (in unit sẽ ghi, hợp lệ) | VPS thật |
| Ghép bằng app máy tính / điện thoại thật; QR quét thật | không có app trong Docker | VPS thật + thiết bị thật |
| `orca-ide auth login`, `account add --agent codex`, `claude setup-token`, `pair --relay`, `pair revoke` | cần đăng nhập tài khoản thật (vé cấm) | vé cài Khoa Chu |
| Tạo bot, connector Telegram, automation | cần app + tài khoản thật | vé cài Khoa Chu |
| Hostinger (giao diện mua, Browser terminal) | không mở trình duyệt đăng nhập | người chụp ảnh [ẢNH 1–6] |

Đã thử bằng cách chạy tạm `orca-ide serve --supervise --no-pairing --bind 127.0.0.1` dưới người dùng `orca` (không systemd): `status --json` ra `"reachable": true`, `pair --rotate --address 100.64.0.1`, `pair --mobile …` (in QR + link), `pair devices`, `bot list --json` (ra `"bots": []`), `account list`, `auth status` («Not signed in.»), rồi `--kiem` đọc được các số này.

## Nhật ký chạy (nguyên văn, mã ghép thật đã cắt)
```
Ubuntu 24.04.5 LTS
Mem:            3985        1148        2578         104         547        2837
overlay          43G   19G   25G  45% /
##### LẦN 1
══ cai-orca · dựng Orca server cho bạn · 31/12/2026 03:06 ══

▶ Bước 1/9 · Kiểm máy chủ
  ✔ Hệ điều hành: ubuntu 24.04
  ⚠ RAM 3985 MB: chạy được nhưng chật. Gói khuyên dùng là 8 GB (KVM 2).
  ✔ Ổ đĩa còn trống: 24 GB
  ✔ Ra được Internet

▶ Bước 2/9 · Cập nhật hệ thống (vài phút, màn hình đứng im là bình thường)
debconf: delaying package configuration, since apt-utils is not installed
  ✔ Gói nền đã sẵn sàng

▶ Bước 3/9 · Tạo người dùng «orca» (Orca không chịu chạy bằng root)
  ✔ Đã tạo người dùng orca
  ⚠ Chế độ thử: bỏ qua loginctl enable-linger.
  ✔ Đã đặt múi giờ Asia/Ho_Chi_Minh (không qua timedatectl)

▶ Bước 4/9 · Cài Node 22, Claude Code, Codex (toàn máy)
debconf: delaying package configuration, since apt-utils is not installed
  ✔ Đã cài Node v22.24.0
  ✔ Claude Code 2.1.358 (Claude Code) · Codex codex-cli 0.180.0

▶ Bước 5/9 · Tailscale (mạng riêng nối VPS, máy tính, điện thoại)
  ✔ Đã cài Tailscale
  ⚠ Chế độ thử: KHÔNG chạy «tailscale up». Dùng IP giả 100.64.0.1.

▶ Bước 6/9 · Cài Orca server (chạy dưới người dùng orca)
  ✔ Đã cài Orca server 1.4.328

▶ Bước 7/9 · Bật Orca thành dịch vụ chạy 24/7 (chỉ nghe trên mạng Tailscale)
  ⚠ Chế độ thử: chỉ kiểm lệnh bằng --dry-run, KHÔNG bật dịch vụ thật.
  ✔ Lệnh dịch vụ hợp lệ (chưa bật vì chế độ thử)

▶ Bước 8/9 · Tạo mã ghép cho máy tính và điện thoại
  ⚠ Chế độ thử: dịch vụ chưa chạy nên KHÔNG tạo mã ghép.

▶ Bước 9/9 · Xong phần máy chủ
  ✔ VPS đã sẵn sàng. Còn 3 thứ bạn cần làm (xem ở trên và ngay dưới đây).

  ══ (c) HAI VIỆC ĐĂNG NHẬP AI — làm SAU khi ghép xong app ══
  Claude (cần token): trên MÁY TÍNH của bạn gõ  claude setup-token  rồi đăng nhập, copy token.
     Quay lại cửa sổ gõ lệnh của VPS, dán:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --dat-token-claude
     Máy sẽ hỏi token (gõ ẩn, không hiện chữ) — dán token vào đó, Enter.
  Codex (cần gói ChatGPT có Codex): dán lần lượt hai dòng:
     su - orca
     orca-ide account add --agent codex
     Máy in một mã ngắn; mở https://auth.openai.com/codex/device trên máy tính, nhập mã.

  Kiểm bất cứ lúc nào:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --kiem

rc=0 (208 giây)
##### LẦN 2
══ cai-orca · dựng Orca server cho bạn · 31/12/2026 10:10 ══

▶ Bước 1/9 · Kiểm máy chủ
  ✔ Hệ điều hành: ubuntu 24.04
  ⚠ RAM 3985 MB: chạy được nhưng chật. Gói khuyên dùng là 8 GB (KVM 2).
  ✔ Ổ đĩa còn trống: 22 GB
  ✔ Ra được Internet

▶ Bước 2/9 · Cập nhật hệ thống (vài phút, màn hình đứng im là bình thường)
  ✔ Gói nền đã sẵn sàng

▶ Bước 3/9 · Tạo người dùng «orca» (Orca không chịu chạy bằng root)
  ✔ Người dùng orca đã có từ lần trước
  ⚠ Chế độ thử: bỏ qua loginctl enable-linger.
  ✔ Múi giờ: Asia/Ho_Chi_Minh

▶ Bước 4/9 · Cài Node 22, Claude Code, Codex (toàn máy)
  ✔ Node đã có: v22.24.0
  ✔ Claude Code 2.1.358 (Claude Code) · Codex codex-cli 0.180.0

▶ Bước 5/9 · Tailscale (mạng riêng nối VPS, máy tính, điện thoại)
  ✔ Tailscale đã có
  ⚠ Chế độ thử: KHÔNG chạy «tailscale up». Dùng IP giả 100.64.0.1.

▶ Bước 6/9 · Cài Orca server (chạy dưới người dùng orca)
  ✔ Orca server đã có từ lần trước — giữ nguyên

▶ Bước 7/9 · Bật Orca thành dịch vụ chạy 24/7 (chỉ nghe trên mạng Tailscale)
  ⚠ Chế độ thử: chỉ kiểm lệnh bằng --dry-run, KHÔNG bật dịch vụ thật.
  ✔ Lệnh dịch vụ hợp lệ (chưa bật vì chế độ thử)

▶ Bước 8/9 · Tạo mã ghép cho máy tính và điện thoại
  ⚠ Chế độ thử: dịch vụ chưa chạy nên KHÔNG tạo mã ghép.

▶ Bước 9/9 · Xong phần máy chủ
  ✔ VPS đã sẵn sàng. Còn 3 thứ bạn cần làm (xem ở trên và ngay dưới đây).

  ══ (c) HAI VIỆC ĐĂNG NHẬP AI — làm SAU khi ghép xong app ══
  Claude (cần token): trên MÁY TÍNH của bạn gõ  claude setup-token  rồi đăng nhập, copy token.
     Quay lại cửa sổ gõ lệnh của VPS, dán:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --dat-token-claude
     Máy sẽ hỏi token (gõ ẩn, không hiện chữ) — dán token vào đó, Enter.
  Codex (cần gói ChatGPT có Codex): dán lần lượt hai dòng:
     su - orca
     orca-ide account add --agent codex
     Máy in một mã ngắn; mở https://auth.openai.com/codex/device trên máy tính, nhập mã.

  Kiểm bất cứ lúc nào:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --kiem

rc=0 (40 giây)
##### --kiem (Orca chưa chạy)

  THỨ                            │ TRẠNG THÁI
  ────────────────────────────── │ ──────────────────────────────
  Dịch vụ Orca (orca-serve)      │ ✘ không rõ
  Tailscale                      │ ✘ chưa nối
  Tài khoản AI                   │ chưa đọc được (Orca chưa chạy)
  Token Claude                   │ — chưa đặt
  Số bot                         │ chưa đọc được (Orca chưa chạy, hoặc cần «orca-ide auth login»)
  Linger (sống sau reboot)       │ ✘ chưa bật

rc=0
##### chạy tạm Orca không systemd để thử mã ghép + --kiem

▶ Bước 8/9 · Tạo mã ghép cho máy tính và điện thoại

  ══ (a) MÃ GHÉP MÁY TÍNH ══  dán vào Orca app → Settings → Remote Orca Servers → Add Server
  Đây là CHÌA KHOÁ vào VPS: chỉ dán vào app trên máy bạn. KHÔNG gửi vào chat, KHÔNG chụp màn hình đăng lên đâu.
Paste this link in Orca: Settings → Remote Orca Servers → Add Server.
orca://pair?<ĐÃ CẮT — mã thật không ghi vào tài liệu>

The client will connect to ws://100.64.0.1:6768.
Treat the link like a password: it grants access to this Orca.

  ══ (b) MÃ GHÉP ĐIỆN THOẠI ══  mở app Orca trên điện thoại → Pair → quét QR hoặc dán link
  (Điện thoại phải đang bật Tailscale, cùng tài khoản với VPS.)
<khung QR>

Scan with Orca Mobile (Pair), or paste this link:
orca://pair?<ĐÃ CẮT — mã thật không ghi vào tài liệu>

The client will connect to ws://100.64.0.1:6768.
Treat the link like a password: it grants access to this Orca.

  THỨ                            │ TRẠNG THÁI
  ────────────────────────────── │ ──────────────────────────────
  Dịch vụ Orca (orca-serve)      │ ✘ không rõ
  Tailscale                      │ ✘ chưa nối
  Tài khoản AI                   │ 0 tài khoản đã thêm (Claude dùng token: xem dòng dưới)
  Token Claude                   │ — chưa đặt
  Số bot                         │ 0
  Linger (sống sau reboot)       │ ✘ chưa bật

rc=0
##### nhật ký tệp có lộ mã không
dòng nhật ký: 55, quyền: 600, số dòng chứa orca://pair: 0
##### lỗi có chủ ý: chạy không phải root
bash: /root/cai-orca.sh: Permission denied
rc=126
```

## Chạy bằng người dùng không phải root
```
══ cai-orca · dựng Orca server cho bạn · 31/12/2026 10:16 ══

▶ Bước 1/9 · Kiểm máy chủ

  ✘ Lệnh này phải chạy bằng quyền root.

  Cách sửa:
   · Trong Browser terminal của Hostinger bạn đã là root sẵn — dán lệnh ở đó.
   · Nếu đang ở máy khác: gõ «sudo -i» rồi dán lại.

  Sửa xong, dán lại đúng dòng cài ban đầu — chạy lại không mất gì.
rc=1
```

## Lệnh phụ đã thử thêm trong container
- Nhập khoá ẩn kiểu mục 8 HUONG-DAN (`read -rs KHOA && printf … > ~/.config/khoa/ten-khoa && chmod 600 …`): tệp quyền `600`, nội dung đúng.
- `--dat-token-claude` với token **giả** `FAKE.token_…`: tệp `claude-token.conf` quyền 600, chủ `orca`, **0 dòng** chứa token trong `/var/log/cai-orca.log`. (Khi thử qua `script` trong Docker, màn hình hiện chữ do ống thử nghiệm tự phản hồi, không phải do script.)
- `--help` in hướng dẫn; tham số lạ (`--linh-tinh`) in lỗi tiếng Việt kèm cách sửa, mã thoát 1.

## Lỗi tìm ra khi thử, đã sửa trong script
1. `--kiem` im lặng thoát vì `grep` không khớp dưới `set -e -o pipefail` → bọc `|| true`, đổi cách đếm.
2. Chờ Orca sẵn sàng đọc nhầm khoá JSON (`runtimeReachable` thay vì `"reachable": true`) → sửa theo đầu ra thật của `orca-ide status --json`.
3. Menu ghi sai «Remote hosts»; đầu ra lệnh `pair` ghi «Remote Orca Servers → Add Server» → sửa theo lệnh.
4. `shellcheck` SC2337 (grep -q trong pipe) ở 2 chỗ → đổi sang `case` và `[[ =~ ]]`.

## Chạy lại sau lần sửa cuối của script (shellcheck không còn note nào)
```
##### chạy lại toàn bộ sau lần sửa cuối (shellcheck sạch)
lần 1: rc=0 (175 giây), số ✔=12, số ✘=0
lần 2: rc=0 (12 giây), số ✔=12, số ✘=0

  THỨ                            │ TRẠNG THÁI
  ────────────────────────────── │ ──────────────────────────────
  Dịch vụ Orca (orca-serve)      │ ✘ không rõ
  Tailscale                      │ ✘ chưa nối
  Tài khoản AI                   │ chưa đọc được (Orca chưa chạy)
  Token Claude                   │ — chưa đặt
  Số bot                         │ chưa đọc được (Orca chưa chạy, hoặc cần «orca-ide auth login»)
  Linger (sống sau reboot)       │ ✘ chưa bật

--kiem rc=0
token giả: quyền 600, dòng chứa token trong nhật ký: 0
```
Lần cuối sửa: bỏ 2 ghi chú shellcheck (SC2126, SC2015), không đổi hành vi; bảng ở trên đo trên bản này.

## Đo thật trên VPS 31/12 (CoS chạy `--kiem`)
Máy: VPS Hostinger, **Ubuntu 26.10** (không phải bản LTS, vẫn chạy được), 4 CPU, 15 GB RAM. Máy này được **cài nền bằng tay theo bản vẽ** trong ngày 31/12; **chưa chạy đường cài đầy đủ của `cai-orca.sh`** (chưa thử 9 bước từ đầu trên máy thật). Lệnh chạy là `cai-orca.sh --kiem`. Bảng in ra nguyên văn:

| Thứ | Trạng thái |
|---|---|
| Dịch vụ Orca (orca-serve) | ✔ đang chạy |
| Tailscale | ✘ chưa nối |
| Tài khoản AI | 0 |
| Token Claude | — chưa đặt |
| Số bot | 0 |
| Linger (sống sau reboot) | ✔ bật |

Đọc kết quả: bảng in đúng với tình trạng máy lúc đó (Orca chạy dưới systemd thật, linger bật, chưa đăng nhập Tailscale/AI, chưa có bot). Phần systemd của `--kiem` nhờ vậy đã được đo trên máy thật; các bước cài, Tailscale `up` và dịch vụ qua đường script vẫn chưa thử trên VPS thật.
