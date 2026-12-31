# Telegram — tạo bot, nhóm Topics, nối vào Orca (bước 6)

Mỗi bot Orca nối với **một bot Telegram riêng**. Ba mẫu bot cần 3 hoặc 4 bot Telegram.

## 1 · Tạo bot Telegram (BotFather)
1. Telegram → tìm **@BotFather** (có dấu tích xanh) → gõ `/newbot`.
2. Đặt tên hiển thị, rồi tên đăng nhập kết thúc bằng `bot` (ví dụ `ten_cua_ban_dieuphoi_bot`).
3. BotFather trả một **token** (dãy dài có dấu `:`). **Token là bí mật**: chỉ dán vào Orca app, không gửi vào nhóm chat.
4. Lặp lại cho mỗi bot. Ghi tên đăng nhập từng bot ra giấy.
5. Tắt Group Privacy cho từng bot: gõ `/setprivacy` → chọn bot → **Disable**. (Hoặc cho bot làm admin nhóm — xem §2.)

> 📸 **[ẢNH 16]** Cuộc trò chuyện với @BotFather sau `/newbot` — khoanh đỏ chỗ token (che token trước khi đăng).

## 2 · Nhóm Telegram bật Topics
1. Telegram → tạo **nhóm mới** → thêm người trong đội. Một người dùng một mình: dùng nhắn riêng với từng bot (DM), khỏi tạo nhóm.
2. Cài đặt nhóm → bật **Topics** (Chủ đề).
3. Tạo 4 topic: **Báo cáo · Duyệt · Hỏi bot · Nhật ký bot**. (Mẫu solo: **Bản tin · Ý tưởng · Nháp · Nhật ký bot**.)
4. Thêm các bot Telegram vào nhóm và **cho làm admin** (bot phải là admin thì mới đọc được tin trong nhóm và gửi được vào topic).

> 📸 **[ẢNH 17]** Nhóm Telegram đã bật Topics, thấy 4 topic ở cột bên — khoanh đỏ tên 4 topic.

## 3 · Nối vào Orca
Trong Orca app (đang ở host VPS), chọn bot → **Connectors → Add → Telegram → Use a BotFather token instead** → dán token → Connect → nhắn `/start` cho bot trong Telegram.
(Nguồn: https://orca.dev/docs/bots/connectors, 31/12. Orca cũng cho quét QR / «Open in Telegram» để tạo bot mới ngay trong app.)

> 📸 **[ẢNH 18]** Orca app: bot → Connectors → Add → Telegram → màn «Use a BotFather token instead» — khoanh đỏ ô dán token (để trống).

**Không có ô chọn topic.** Bot trả lời khi được **@nhắc** trong nhóm/topic, hoặc khi bạn **trả lời đúng tin của nó**. Quy ước: chỉ @nhắc bot ở topic hợp việc (ví dụ @nhắc Điều phối ở topic Hỏi bot).

## 4 · Who can ask
- Mặc định **chỉ chủ** (bạn) hỏi được bot.
- Muốn thêm người: tab **People / Who can ask** của bot → thêm. Họ phải đã nhắn trong nhóm chung hoặc DM thì mới hiện trong danh sách.
- Yêu cầu của người đó **chạy bằng quyền của bạn trên VPS của bạn** → chỉ thêm người bạn tin như tin chính mình ngồi cạnh bàn phím.

> 📸 **[ẢNH 19]** Orca app: bot → People / Who can ask — khoanh đỏ nút thêm người.

## 5 · Giới hạn cần nhớ
- Mỗi tin Telegram tối đa ~4.096 ký tự → bảo bot **báo ngắn dưới 4.000 ký tự**. Dài hơn: bot gửi tệp hoặc tách tin.
- Telegram **không cho bot đọc tin của bot khác**. Các bot trao việc cho nhau qua tệp trong thư mục chung và qua Orca. Topic «Nhật ký bot» là cho **người** đọc.
- Bot không thấy tin trong nhóm → kiểm hai thứ: Group Privacy đã tắt, bot đã là admin; xong **gỡ bot ra khỏi nhóm rồi thêm lại**.

## SOUL — gắn vai cho từng bot
Mỗi bot có một thư mục riêng trên VPS (dạng `/home/orca/.orca/bots/<tên-bot>-<mã>/`) chứa `AGENTS.md`, `CLAUDE.md`, `MEMORY.md`, `SOUL.md`, `bot.json`. `SOUL.md` là tệp vai của bot; bot đọc lại ở **lượt trả lời kế tiếp**. (Trang chủ Orca không nhắc tệp này, nhưng đo thật trên Orca 1.4.327 ngày 31/12 là có.)
1. Tạo bot: Orca app → thanh bên **Bots → + → New bot → Start from scratch**, đặt tên, chọn máy = VPS, chọn Agent (Claude hay Codex đúng theo mẫu), bấm **Create**.
2. **Cách chính:** chọn bot → tab **Files** → mở **SOUL.md** → xoá nội dung cũ, dán nguyên nội dung tệp `SOUL-<bot>.md` của mẫu đã chọn (đã điền `[BẠN CHỐT]`) → lưu.
3. **Cách phụ** (khi không thấy tab Files): mở chat với bot, dán nội dung SOUL, thêm câu: «Hãy lưu đoạn trên thành tệp SOUL.md trong thư mục của bạn và luôn làm theo. Lưu xong cho tôi xem tệp.»
4. Kiểm: mở lại tab **Files** → `SOUL.md` đúng nội dung mẫu.
Chỗ có `[BẠN CHỐT]` phải điền số thật trước khi dán. Nhờ Claude (skill) hỏi từng số, **không tự điền thay**.
Orca **không có lệnh đổi tên bot**: đặt nhầm tên thì tạo bot mới.

## Kiểm
Trong topic **Hỏi bot** gõ `@<bot-điều-phối> bạn đang làm vai gì?` → bot trả lời trong 1 phút, tóm đúng vai trong SOUL. Người **không** nằm trong Who can ask nhắn thử thì bot không trả lời. Hỏi người dùng kết quả cả hai.

> 📸 **[ẢNH 20]** Bot trả lời trong topic Hỏi bot — khoanh đỏ câu trả lời về vai.
