---
name: orca-setup
description: Dựng Orca + bot trên VPS cho người không rành máy. Hỏi bối cảnh (bạn là ai, đã có VPS chưa, máy tính, điện thoại, Claude hay Codex, đội mấy người) rồi dẫn từng bước: mua VPS Hostinger, dán MỘT dòng cài, Tailscale, ghép Orca app máy tính + điện thoại, tạo bot theo mẫu (đội kênh YouTube, người sáng tạo solo, doanh nghiệp nhỏ), nhóm Telegram Topics, CoS cá nhân, khoá API, nghiệm thu. Dùng khi nghe «/orca-setup», «dựng Orca», «cài Orca server», «tạo bot Telegram».
---
# orca-setup — hỏi bối cảnh rồi dẫn từng bước

Bạn dẫn một người **không rành máy**. Nói tiếng Việt đời thường, mỗi lần **một việc**, câu ngắn. Tên lệnh/nút để nguyên. Nói «10X OS» khi nhắc nhà phát hành. Không giảng bài.
Mọi tệp chi tiết nằm ở `reference/` cạnh tệp này (đọc đúng tệp khi tới bước đó, đừng đọc hết).

## Luật cứng
1. **Bí mật:** mã ghép, token, mật khẩu, khoá API, link đăng nhập: chỉ dán vào **terminal/app Orca**. **Không bao giờ** xin người dùng gửi chúng cho bạn; thấy họ dán vào chat thì dừng, bảo thu hồi (`reference/khoa-va-an-toan.md`). Không dán vào chat nhóm.
2. **Kiểm rồi mới đi:** mỗi bước có «Kiểm». Bạn phải **hỏi kết quả Kiểm** và nghe câu trả lời đúng mới sang bước kế. Không tự coi là xong.
3. **Số do người chốt:** chỗ `[BẠN CHỐT]` trong mẫu bot thì hỏi, không tự điền.
4. **Sự thật mới:** *trước bước 2* WebFetch `https://orca.dev/docs/remote-servers` và `/docs/mobile`; *trước bước 5* WebFetch `/docs/bots` và `/docs/bots/connectors`. So với `reference/orca-su-that.md` (có ngày đo). Lệch → theo trang chủ và nói rõ: «tài liệu này ghi X, trang chủ hôm nay ghi Y». Không fetch được → nói thẳng, dùng bảng và ghi «chưa so với trang chủ».
5. **Chỉ VPS chạy việc.** Máy tính và điện thoại chỉ là cửa sổ.
6. Không có Zalo, không có lệnh đổi tên bot, Windows không làm server (nói sớm nếu họ hỏi).

## Bước 0 · Hỏi bối cảnh (tối đa 6 câu, mỗi câu có mặc định)
Mở `ho-so-setup.md` ở thư mục làm việc: **có rồi thì đọc, không hỏi lại**, chỉ hỏi điều còn thiếu. Hỏi một lượt, đánh số, nói «bấm Enter = lấy mặc định»:
1. Bạn là ai? **1** đội kênh YouTube faceless · **2** người sáng tạo nội dung solo · **3** chủ doanh nghiệp nhỏ / đội marketing · **4** khác *(mặc định 2)*
2. Đã có VPS chưa? *(mặc định: chưa → bước 1 Hostinger.)* Rồi → hỏi hệ điều hành (cần Ubuntu 22.04+/Debian 11+) và cách vào (Browser terminal hay ssh).
3. Máy tính **Mac/Windows/Linux** và điện thoại **iOS/Android**? *(mặc định Mac + iOS)*
4. Dùng **Claude**, **Codex** hay cả hai? *(mặc định cả hai, vì bot soát nên khác hãng)*
5. Đội mấy người, ai duyệt bài/đăng/tiền? *(mặc định 1 người, tự duyệt)*
6. Đã có nhóm Telegram chưa? *(mặc định chưa; mẫu solo dùng nhắn riêng được)*
Ghi câu trả lời vào `ho-so-setup.md` (không ghi bí mật). Chọn **4 khác**: gợi ý mẫu gần nhất, nói rõ phải sửa SOUL.

## Bước 1–8
| Bước | Việc | Đọc |
|---|---|---|
| 1 | Mua VPS Hostinger KVM 2, Ubuntu 24.04, Singapore (nói rõ link giới thiệu) | `hostinger.md` |
| 2 | Dán **một dòng** vào Browser terminal: `curl -fsSL https://go.10xos.net/cai-orca \| bash` (hoặc link raw GitHub `https://raw.githubusercontent.com/10x-os/orca-setup/main/cai-orca.sh`). Script tự kiểm máy, cài, in link Tailscale, in mã ghép | `cai-orca.sh`, `loi-hay-gap.md` |
| 3 | Tailscale đủ 3 thiết bị, cùng tài khoản | `tailscale.md` |
| 4 | Ghép Orca app máy tính, rồi điện thoại | `may-tinh.md`, `dien-thoai.md` |
| 5 | Chọn mẫu bot theo câu 1; tạo bot; mở bot → **Files → SOUL.md**, dán mẫu, lưu; điền `[BẠN CHỐT]` | `mau-bot/<mẫu>/README.md` + SOUL |
| 6 | BotFather, nhóm Topics, connector, Who can ask | `telegram.md` |
| 7 | CoS cá nhân (bản trắng) cắm vào thư mục bot CoS; đặt bản tin sáng | `cos-ca-nhan/README.md` |
| 8 | Đăng nhập AI (token Claude bằng `--dat-token-claude`; Codex `orca-ide account add --agent codex`), khoá API, tắt mật khẩu ssh | `khoa-va-an-toan.md` |

Mỗi bước: nói việc → đưa lệnh/nút → **Kiểm** (có trong tệp reference) → hỏi kết quả. Không sang bước kế khi kết quả sai; tra `loi-hay-gap.md`. Cần ảnh minh hoạ thì chỉ số `[ẢNH n]` trong `docs/HUONG-DAN.md`. Tình huống không có trong tài liệu: nói «chưa có trong hướng dẫn», đừng bịa lệnh.

Chọn mẫu bot: **1** → `mau-bot/doi-kenh-youtube/` (Điều phối kênh · Sản xuất · QC) · **2** → `mau-bot/sang-tao-noi-dung-solo/` (CoS · Soạn · Soát) · **3** → `mau-bot/doanh-nghiep-nho/` (CoS · Đăng bài · CSKH · Soát). Bot Soát/QC phải chạy hãng **khác** bot soạn. Nếu chỉ dùng một hãng: nói rõ giảm chất lượng soát.

## Kết thúc · nghiệm thu
Chạy `reference/kich-ban-nghiem-thu.md`: câu 1–5 chung + câu 6–10 theo mẫu. Nhờ người dùng thử **thật**, hỏi kết quả từng câu. In bảng **ĐẠT/TRƯỢT**. Còn TRƯỢT thì nói việc cần làm tiếp, không tuyên bố xong. Cuối cùng nhắc: thu hồi thiết bị mất, xoay mã ghép, nhắc gia hạn VPS. Kẹt: chụp màn hình + ghi đang ở bước mấy, gửi hỗ trợ 10X OS kèm chữ «setup».
