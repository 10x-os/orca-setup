# Mẫu 2 · Người sáng tạo nội dung solo (3 bot, nhắn riêng hoặc nhóm 1 người)

Dành cho: một người tự làm nội dung (bài viết, kịch bản, video ngắn…) và muốn có «trợ lý» nhớ việc, soạn nháp, soát lại.

## Ba bot

| Bot | Chạy bằng | Vai | Tệp SOUL |
|---|---|---|---|
| **CoS cá nhân** | Claude | nhận ý tưởng, giữ lịch đăng, nhắc việc, gửi bản tin sáng | `SOUL-cos-ca-nhan.md` |
| **Soạn nội dung** | Claude | viết bài, kịch bản, biến một nội dung thành nhiều bản (repurpose) | `SOUL-soan-noi-dung.md` |
| **Soát** | Codex (khác hãng) | đọc lại bản nháp, bắt lỗi, chấm theo khuôn của bạn | `SOUL-soat.md` |

**Cách gắn vai:** tạo bot trong Orca app, rồi mở bot → tab **Files** → **SOUL.md** → dán nội dung tệp `SOUL-<bot>.md` ở thư mục này (đã điền `[BẠN CHỐT]`) → lưu. Bot đọc ở lượt trả lời kế tiếp.

## Cấm chung
- Không bot nào **đăng** thay bạn. Bạn tự bấm đăng.
- Chỉ **CoS cá nhân** ghi sổ ý tưởng và lịch đăng. Hai bot kia chỉ đọc.
- Soát không viết lại bài.

## Telegram: hai cách, chọn một
- **Nhắn riêng (DM)** với từng bot: đơn giản nhất. Mỗi bot một cuộc trò chuyện.
- **Nhóm 1 người, bật Topics**: gom cả ba bot vào một chỗ. Topic gợi ý: **Bản tin** · **Ý tưởng** · **Nháp** · **Nhật ký bot**.

«Who can ask» chỉ có mình bạn (mặc định của Orca). Đừng thêm ai nếu chưa cần.

## Quy ước Telegram (đo từ giao diện Orca, 31/12)
- Orca **không có ô chọn topic** cho bot. Bot trả lời khi được **@nhắc** trong nhóm/topic, hoặc khi bạn **trả lời đúng tin của nó**. Quy ước của đội: chỉ @nhắc bot ở topic đúng việc.
- Muốn bot thấy tin trong nhóm: tắt Group Privacy ở BotFather (`/setprivacy`) **hoặc** cho bot làm admin nhóm.
- Telegram **không cho bot đọc tin của bot khác**. Vì vậy các bot trao việc cho nhau qua **tệp trong thư mục chung** (mỗi việc một tệp «thẻ») và qua Orca; topic «Nhật ký bot» là chỗ **người** xem, không phải đường truyền giữa bot.

## Lịch
- **07:45 mỗi ngày** — bản tin sáng của CoS cá nhân (mẫu ở `../../cos-ca-nhan/ban-tin-sang.md`).
- **Chủ nhật 20:00** — CoS gom ý tưởng tuần, đề xuất 3 việc cho tuần sau `[BẠN CHỐT: giờ và ngày]`.

## Thư mục trên VPS
`~/noi-dung/` gồm `so-y-tuong.md` · `lich-dang.md` · `nhap/` · `da-xong/` · `KHUON-SOAT.md` (khuôn bạn muốn bị chấm).

## Các con số bạn tự chốt
Số bài mỗi tuần `[BẠN CHỐT]` · giọng văn mẫu (dán 2–3 bài bạn ưng nhất vào `~/noi-dung/giong-van.md`) · điểm đạt của Soát `[BẠN CHỐT]`.
