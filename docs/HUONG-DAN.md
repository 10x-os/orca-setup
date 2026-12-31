# Tự dựng Orca để bot làm việc cho bạn — hướng dẫn cho người không rành máy (bản 1 · 31/12/2026)

![Sơ đồ: VPS chạy bot, máy tính và điện thoại là cửa sổ nhìn vào, Tailscale nối ba thiết bị, Telegram là nơi trò chuyện](so-do.svg)

> Làm xong trong khoảng **2 giờ** (phần lớn là ngồi chờ máy). Đọc hết một lượt trước khi làm.
> Mỗi mục có **Kiểm** ở cuối: không qua Kiểm thì chưa sang mục sau.
> 🔴 Mã ghép, token, mật khẩu, khoá: **chỉ dán vào cửa sổ gõ lệnh hoặc app Orca**, không dán vào nhóm chat.
> Vấp ở đâu thì **hướng dẫn này sai ở chỗ đó**: chụp màn hình gửi lại, đừng nghĩ là mình dốt.
> Muốn có người dẫn từng bước: cài skill `orca-setup` (thư mục `skills/orca-setup/`) vào Claude Code hoặc Claude Desktop rồi gõ `/orca-setup`.
> Sự thật về Orca lấy từ https://orca.dev/docs (đo lại ngày 31/12/2026).

## 0 · Bức tranh: 4 thứ, 1 chỗ chạy việc
| Thứ | Ở đâu | Làm gì |
|---|---|---|
| **VPS** (máy chủ) | thuê ở Hostinger, chạy 24/7 | nơi các bot sống, chạy Claude/Codex, nhận lịch, nhận tin Telegram |
| **Orca app** | máy tính của bạn (Mac/Windows/Linux) | màn hình điều khiển: tạo bot, xem tệp, mở cửa sổ gõ lệnh lên VPS |
| **Orca Mobile** | điện thoại (iPhone/Android) | chat với bot, bấm duyệt, đọc báo cáo khi xa máy |
| **Tailscale** | cài trên cả 3, cùng một tài khoản | mạng riêng nối ba thiết bị, không mở cổng ra Internet |
| **Telegram** | điện thoại và máy tính của cả đội | nơi đội nói chuyện với bot, nhận báo cáo, bấm duyệt |

Nguyên tắc: **chỉ VPS chạy việc**. Tắt máy tính và điện thoại, bot vẫn chạy.

**Chuẩn bị trước:**
- Thẻ thanh toán quốc tế (Visa/Mastercard) để thuê VPS.
- Tài khoản Tailscale miễn phí (đăng ký bằng Google/GitHub tại https://login.tailscale.com).
- Tài khoản AI **của bạn**: Claude (gói dùng được Claude Code) và/hoặc ChatGPT (gói có Codex). Bạn trả tiền phần này.
- Tài khoản Orca (đăng ký ngay trong app).
- Telegram trên điện thoại.

## 1 · Mua VPS ở Hostinger (15 phút)
Đã có VPS Ubuntu 22.04+ (hoặc Debian 11+), RAM ≥ 4 GB, đĩa ≥ 20 GB, có quyền root → bỏ qua mục này.

👉 Đường vào trang mua: <https://go.10xos.net/hostinger>

> Nói trước cho rõ: **đây là link giới thiệu** của 10X OS. Bạn mua qua đó thì 10X OS nhận một phần hoa hồng từ Hostinger, bạn thường được giảm giá. Bạn không thích thì vào thẳng `hostinger.com` cũng được, hướng dẫn vẫn đúng y hệt và 10X OS vẫn hỗ trợ như thường.

1. Chọn gói **VPS KVM 2** (2 CPU · 8 GB RAM · 100 GB đĩa). Mua gói to hơn cũng được nhưng không cần. **Gói 2 GB thì đừng mua**, chạy không nổi.
2. **Nơi đặt máy: Singapore.**
3. Hệ điều hành: **Ubuntu 24.04** (bản thường, **không cần** bản kèm Docker).
4. Đặt **mật khẩu root** thật dài, **lưu ngay vào nơi an toàn**.
5. Thanh toán, chờ khoảng 5 phút máy dựng xong.

> 📸 **[ẢNH 1]** gói KVM 2 · **[ẢNH 2]** chọn Singapore · **[ẢNH 3]** chọn Ubuntu 24.04 · **[ẢNH 4]** ô đặt mật khẩu root

6. Trong trang quản lý máy, bấm **Browser terminal**: một khung nền đen hiện ra, con trỏ nhấp nháy. Đây là nơi bạn dán lệnh. Trong khung này **Ctrl+V có thể không dán được**: bấm chuột phải rồi chọn Paste.

> 📸 **[ẢNH 5]** trang quản lý VPS (nút Browser terminal) · **[ẢNH 6]** Browser terminal đã mở

**Kiểm:** trong khung đen gõ `whoami` → ra `root`. Gõ `cat /etc/os-release | head -2` → thấy `Ubuntu 24.04`.

## 2 · Dán MỘT dòng để cài (20–30 phút)
Trước khi dán, **làm sẵn** hai việc cho đỡ chờ: cài app **Tailscale** trên điện thoại hoặc máy tính và đăng nhập (xem mục 3).

Trong Browser terminal, dán đúng một dòng này rồi bấm Enter:

```
curl -fsSL https://go.10xos.net/cai-orca | bash
```

Cùng tệp, link gốc trên GitHub (dùng khi link ngắn trục trặc):

```
curl -fsSL https://raw.githubusercontent.com/10x-os/orca-setup/main/cai-orca.sh | bash
```

Tệp là mã mở: bạn hoặc người bạn nhờ có thể đọc từng dòng ở https://github.com/10x-os/orca-setup/blob/main/cai-orca.sh trước khi chạy.

> 📸 **[ẢNH 7]** dòng lệnh đã dán trong Browser terminal, đang chạy bước 1/9

Máy tự làm **9 bước**, mỗi bước in ✔ (xong) hoặc ✘ (lỗi, kèm cách sửa bằng tiếng Việt):

| Bước | Việc |
|---|---|
| 1 | kiểm máy: Ubuntu 22.04+/Debian 11+, RAM ≥ 4 GB (cảnh báo nếu dưới 8 GB), đĩa ≥ 20 GB |
| 2 | cập nhật hệ thống |
| 3 | tạo người dùng `orca` (Orca không chịu chạy bằng root), bật «linger», đặt múi giờ Việt Nam |
| 4 | cài Node 22, Claude Code, Codex |
| 5 | cài Tailscale và **chờ bạn đăng nhập** |
| 6 | cài Orca server |
| 7 | bật Orca thành dịch vụ chạy 24/7, **chỉ nghe trên mạng Tailscale** |
| 8 | tạo mã ghép cho máy tính và điện thoại |
| 9 | in những việc còn lại |

🔴 **Ở bước 5**, màn hình in một khung và một **link đăng nhập Tailscale**. Việc của bạn: mở link đó trên điện thoại hoặc máy tính, đăng nhập, bấm **Connect**. Máy tự đi tiếp khi bạn bấm xong (chờ tối đa 10 phút). Đừng đóng cửa sổ.

> 📸 **[ẢNH 8]** link đăng nhập Tailscale trong terminal (che nửa cuối link)

Chạy xong, màn hình in **ba thứ bạn cần** (chỉ in ra màn hình, không ghi vào tệp nhật ký):
- **(a)** mã ghép máy tính (dòng bắt đầu `orca://pair?…`)
- **(b)** khung QR và link cho điện thoại
- **(c)** hai việc đăng nhập AI làm sau (xem mục 8)

> 📸 **[ẢNH 11]** màn hình kết thúc cài: có (a) (b) (c) (che mã)

Chạy lại dòng lệnh lần 2 cũng không hỏng gì (cần mã mới thì cứ chạy lại). Xem tình trạng bất cứ lúc nào:
```
curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --kiem
```
In ra bảng: dịch vụ Orca · Tailscale · tài khoản AI · số bot.

**Kiểm:** bảng `--kiem` ghi «✔ đang chạy» ở dòng Dịch vụ Orca và «✔ nối, IP 100.x.x.x» ở dòng Tailscale.

## 3 · Tailscale trên đủ 3 thiết bị
1. **VPS:** máy tự cài ở mục 2.
2. **Máy tính:** tải https://tailscale.com/download, cài, đăng nhập **cùng tài khoản**.
3. **Điện thoại:** App Store / Google Play «Tailscale», đăng nhập **cùng tài khoản**, bật công tắc.

> 📸 **[ẢNH 9]** trang đăng nhập Tailscale trên điện thoại (nút Connect) · **[ẢNH 10]** trang admin Tailscale thấy 3 thiết bị Connected

**Kiểm:** trên máy tính mở Terminal/PowerShell gõ `ping 100.x.x.x` (IP VPS máy đã in) → có trả lời. App Tailscale trên điện thoại thấy VPS màu xanh.

## 4 · Ghép Orca app (máy tính) và Orca Mobile (điện thoại)
**Máy tính**
1. Tải app ở https://orca.dev (Mac, Windows, Linux), cài, mở, đăng nhập Orca.
2. **Settings → Remote Orca Servers → Add Server**, dán dòng `orca://pair?…` ở phần (a), đặt tên (ví dụ `vps-orca`), bấm Add.
3. Cần mã mới: trong Browser terminal dán `curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --ma`.

> 📸 **[ẢNH 12]** màn Add Server (để trống) · **[ẢNH 13]** host đã Connected ở cột trái

**Điện thoại**
1. Cài **Orca IDE**: iPhone https://apps.apple.com/app/orca-ide/id6766130217 · Android https://play.google.com/store/apps/details?id=dev.orca.app
2. Bật Tailscale. Mở app → **Pair** → quét khung QR ở phần (b) (hoặc dán link).
3. Muốn dùng khi **không bật Tailscale** (4G, mạng lạ): cần đăng nhập Orca trên VPS (`su - orca` rồi `orca-ide auth login`), sau đó `orca-ide pair --mobile --relay`.

> 📸 **[ẢNH 14]** màn Pair trên điện thoại · **[ẢNH 15]** điện thoại đã ghép

🔴 Mã ghép **là chìa khoá vào VPS**. Chỉ dán vào app. Mất điện thoại/máy tính: `su - orca` rồi `orca-ide pair devices` và `orca-ide pair revoke <id>`.
Windows: ghép vào server Linux bình thường; chỉ không dùng Windows **làm server**.

**Kiểm:** Orca app máy tính → **New terminal** trên host đó → gõ `hostname` ra tên VPS. Trên điện thoại thấy host, mở được chat.

## 5 · Chọn mẫu bot và tạo bot
Chọn **một** mẫu hợp bạn nhất. Mỗi mẫu có thư mục trong `skills/orca-setup/mau-bot/`:

| Bạn là… | Mẫu | Bot (hãng) |
|---|---|---|
| đội làm kênh YouTube không lộ mặt | `doi-kenh-youtube` | Điều phối kênh (Claude) · Sản xuất (Claude) · QC kênh (Codex) |
| người tự làm nội dung | `sang-tao-noi-dung-solo` | CoS cá nhân (Claude) · Soạn nội dung (Claude) · Soát (Codex) |
| chủ doanh nghiệp nhỏ / đội marketing | `doanh-nghiep-nho` | CoS điều phối (Claude) · Đăng bài (Claude) · Cộng đồng/CSKH (Claude) · Soát (Codex) |

Bot soát chạy hãng **khác** bot làm: cùng hãng thì hay bỏ sót đúng lỗi mà chính nó hay mắc.
Mỗi mẫu có `README.md` (bot nào, vai gì, cấm gì, lịch) và một tệp `SOUL-<bot>.md` cho từng bot. Chỗ `[BẠN CHỐT]` là **số hay tên bạn phải tự quyết** (điểm đạt, người duyệt, giờ đăng…). Đừng để máy hay người khác điền hộ.

Tạo bot: Orca app → chọn host VPS → thanh bên **Bots → + → New bot → Start from scratch**, đặt tên, chọn máy = VPS, chọn Agent (Claude hay Codex đúng bảng), bấm **Create**. Orca **không có lệnh đổi tên bot**: đặt nhầm tên thì tạo bot mới.
Gắn vai: chọn bot → tab **Files** → mở `SOUL.md`, dán nội dung tệp `SOUL-<bot>.md` (đã điền `[BẠN CHỐT]`) vào, lưu; bot đọc ở lượt kế. Không thấy tab Files thì dán vào chat với bot kèm câu: «Hãy lưu đoạn trên thành tệp SOUL.md trong thư mục làm việc của bạn và luôn làm theo.»
Với Claude trên VPS: **Settings → Agents → host → Claude → Permissions «Approve for me»**.

**Kiểm:** tab **Files** của bot có `SOUL.md` đúng nội dung.

## 6 · Telegram: bot, nhóm Topics, nối vào Orca
1. Telegram → **@BotFather** → `/newbot`, lấy **token** (mỗi bot một token). Token là bí mật. Gõ `/setprivacy` → chọn bot → **Disable**.
2. Tạo nhóm cho đội (đội 1 người: dùng nhắn riêng với từng bot, khỏi tạo nhóm). Bật **Topics**, tạo 4 topic: **Báo cáo · Duyệt · Hỏi bot · Nhật ký bot**. Thêm các bot vào nhóm và **cho làm admin**.
3. Orca app → bot → **Connectors → Add → Telegram → Use a BotFather token instead**, dán token, Connect, nhắn `/start` cho bot.
4. Tab **People / Who can ask** của bot: thêm những người trong đội. Người ngoài danh sách thì bot không trả lời. Chỉ thêm người bạn tin như tin chính mình ngồi cạnh bàn phím.
5. **Không có ô chọn topic.** Bot trả lời khi được **@nhắc** (hoặc khi bạn trả lời đúng tin của nó). Quy ước: @nhắc bot ở topic hợp việc.
6. Tin dài hơn ~4.000 ký tự có thể không tới: bảo bot báo ngắn.

> 📸 **[ẢNH 16]** BotFather sau `/newbot` (che token) · **[ẢNH 17]** nhóm bật Topics, 4 topic · **[ẢNH 18]** Connectors → Telegram → ô dán token (để trống) · **[ẢNH 19]** tab Who can ask

**Kiểm:** gõ `@<bot> bạn đang làm vai gì?` ở topic Hỏi bot → bot trả lời trong 1 phút, đúng vai. Một người ngoài danh sách nhắn thử → bot im.

## 7 · CoS cá nhân (bản trắng, tuỳ chọn nhưng nên có)
CoS là «chánh văn phòng» của bạn: nhận việc, nhớ giúp, nhắc đúng lúc, báo cáo 4 dòng **vào · ra · dở · cần gật**. Bản trắng ở `skills/orca-setup/cos-ca-nhan/`: `AGENTS.md` (≤ 40 dòng) + hai skill `tiep`, `nhan-viec` + mẫu bản tin sáng 07:45.
Cách cắm vào thư mục làm việc của bot CoS trên VPS: xem `skills/orca-setup/cos-ca-nhan/README.md`. Bản tin sáng: tạo lịch bằng lệnh `orca automations create` trong `ban-tin-sang.md` hoặc panel **Automations** của bot; dán vào chat chỉ là cách phụ.

**Kiểm:** nhắn bot «tiếp» → bot trả đúng 4 dòng.

## 8 · Đăng nhập AI, khoá API, an toàn
**Claude (cần token):** trên **máy tính** gõ `claude setup-token`, đăng nhập, copy token. Trong Browser terminal của VPS:
```
curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --dat-token-claude
```
Máy hỏi token (gõ ẩn, không hiện chữ), dán, Enter. Máy cất vào tệp riêng quyền 600 rồi khởi động lại Orca.
**Codex:** `su - orca` rồi `orca-ide account add --agent codex`. Máy in một mã ngắn; mở https://auth.openai.com/codex/device trên máy tính, nhập mã.
**Khoá API** (giọng đọc, YouTube Data API, công cụ đăng bài…): đặt ở VPS bằng **New terminal** của Orca app, **không** qua Telegram:
```
mkdir -p ~/.config/khoa && chmod 700 ~/.config/khoa
read -rs KHOA && printf '%s' "$KHOA" > ~/.config/khoa/ten-khoa && chmod 600 ~/.config/khoa/ten-khoa && unset KHOA
```
Bot đọc bằng `cat`, không in ra chat.
**Tắt đăng nhập bằng mật khẩu** (sau khi chắc chắn vào được bằng cách khác): trong `/etc/ssh/sshd_config` đặt `PasswordAuthentication no`, `systemctl restart ssh`; mở cửa sổ ssh mới thử trước khi đóng cửa sổ cũ.
**Thu hồi:** lộ token bot → BotFather `/revoke`. Mất thiết bị → `orca-ide pair revoke <id>`. Lộ token Claude → chạy lại `claude setup-token`.
**Dữ liệu kênh:** VPS **không dựng video**. Việc dựng chạy ở nơi khác (dịch vụ dựng đám mây hoặc máy Windows/Mac của bạn kéo phiếu về).

**Kiểm:** `... --kiem` ghi «✔ đã đặt» ở dòng Token Claude (hoặc có tài khoản Codex ở dòng Tài khoản AI).

## 9 · Nghiệm thu
Chạy bộ câu thử ở `skills/orca-setup/reference/kich-ban-nghiem-thu.md`: 5 câu chung và 5 câu theo mẫu bot bạn chọn. Mỗi câu ghi ĐẠT hoặc TRƯỢT. Còn TRƯỢT thì tra mục 10 rồi thử lại, đừng coi là xong.

## 10 · Lỗi hay gặp
| Thấy | Vì | Sửa |
|---|---|---|
| Script báo «RAM chỉ có … MB» | mua gói 2 GB | nâng lên KVM 2 (8 GB); tối thiểu 4 GB |
| Script dừng ở bước Tailscale «Hết 600 giây» | chưa mở link kịp | dán lại dòng cài, mở link mới ngay, bấm Connect |
| «Refusing to run as root» khi tự cài Orca | đang là root | dùng dòng cài ở mục 2 (tự chạy dưới người dùng `orca`) |
| `systemctl --user` báo «Failed to connect to bus» | thiếu biến phiên khi vào bằng su | `export XDG_RUNTIME_DIR=/run/user/$(id -u) DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$(id -u)/bus` |
| App ghép xong nhưng Disconnected | Tailscale máy tính tắt, hoặc VPS đổi IP | bật Tailscale; chạy lại dòng cài |
| Điện thoại quét QR không nối | khác tài khoản Tailscale hoặc chưa bật | cùng tài khoản, bật công tắc; hoặc dùng `--relay` |
| Claude không bật được Full access | chạy bằng root | dùng người dùng `orca`; «Approve for me» |
| Bot không trả lời trên Telegram | chưa @nhắc, chưa trong Who can ask, hoặc Group Privacy còn bật | @nhắc; thêm người; `/setprivacy` Disable; gỡ bot rồi thêm lại |
| Bot trả lời mà tin không tới | tin > 4.000 ký tự, hoặc bot chưa là admin | làm bot admin; bảo bot báo ngắn |
| Tạo bot bằng lệnh không ra bot | `bot create` chỉ **đề xuất** thẻ cho chủ chấp nhận; chưa `orca-ide auth login` | tạo bằng nút trong app |
| Mã ghép in ra khác lần trước | mỗi lần sinh mã mới | bình thường; thiết bị đã ghép không mất |
| Khởi động lại VPS bot chết | thiếu linger | `loginctl enable-linger orca` (bằng root) |

Danh sách đầy đủ hơn: `skills/orca-setup/reference/loi-hay-gap.md`.

## 11 · Thứ tự trong một buổi (≈ 2 giờ)
Mua VPS (15 phút) → dán một dòng + đăng nhập Tailscale (30) → ghép máy tính và điện thoại (10) → tạo bot theo mẫu (30) → Telegram (20) → đăng nhập AI + khoá (10) → nghiệm thu (10).
Kẹt ở đâu: chụp màn hình lỗi + ghi đang ở mục nào, gửi đội hỗ trợ 10X OS kèm chữ «setup».

---

## Danh sách ảnh cần chụp — [ẢNH n] (cho người chụp ảnh)
Chụp bằng tài khoản thử, **che** token, mật khẩu, mã ghép, IP thật, email. Khoanh đỏ bằng nét dày. Đặt tên tệp `anh-<số>.png`.

| Số | Trang / màn | Chụp gì, khoanh gì | Chèn ở |
|---|---|---|---|
| 1 | Hostinger → trang chọn gói VPS | khoanh gói **KVM 2** (2 vCPU · 8 GB · 100 GB) | mục 1 |
| 2 | Hostinger → bước chọn nơi đặt máy | khoanh **Singapore** | mục 1 |
| 3 | Hostinger → chọn hệ điều hành | khoanh **Ubuntu 24.04** (bản không kèm Docker) | mục 1 |
| 4 | Hostinger → ô đặt mật khẩu root | che mật khẩu, khoanh ô nhập | mục 1 |
| 5 | Hostinger → trang quản lý VPS | khoanh nút **Browser terminal** và dãy IP (che IP khi đăng) | mục 1 |
| 6 | Browser terminal vừa mở | khung nền đen, con trỏ nhấp nháy | mục 1 |
| 7 | Browser terminal | dòng `curl … cai-orca … \| bash` đã dán, màn hình hiện «Bước 1/9» | mục 2 |
| 8 | Browser terminal ở bước 5/9 | khung «VIỆC CỦA BẠN BÂY GIỜ» và link Tailscale; che nửa cuối link | mục 2 |
| 9 | Trang đăng nhập Tailscale trên điện thoại | khoanh nút **Connect** | mục 3 |
| 10 | https://login.tailscale.com/admin/machines | khoanh 3 thiết bị (VPS, máy tính, điện thoại) đều Connected | mục 3 |
| 11 | Browser terminal cuối script | khung có (a) mã ghép máy tính, (b) QR, (c) hai việc đăng nhập AI; che mã và QR | mục 2 |
| 12 | Orca app → Settings → Remote Orca Servers → Add Server | khoanh ô dán mã (để trống) và nút Add | mục 4 |
| 13 | Orca app, cột trái | khoanh host đã ghép, trạng thái Connected | mục 4 |
| 14 | Orca Mobile → màn Pair | khoanh nút quét QR | mục 4 |
| 15 | Orca Mobile sau khi ghép | khoanh host Connected | mục 4 |
| 16 | Telegram → @BotFather sau `/newbot` | khoanh chỗ token; **che token** | mục 6 |
| 17 | Nhóm Telegram bật Topics | khoanh tên 4 topic: Báo cáo · Duyệt · Hỏi bot · Nhật ký bot | mục 6 |
| 18 | Orca app → bot → Connectors → Add → Telegram → Use a BotFather token instead | khoanh ô dán token (để trống) | mục 6 |
| 19 | Orca app → bot → People / Who can ask | khoanh nút thêm người | mục 6 |
| 20 | Topic Hỏi bot | khoanh câu bot trả lời «bạn đang làm vai gì?» | mục 6 |
