# Bản tin sáng 07:45 — mẫu automation

Có ba cách đặt bản tin. **Cách chính** là lệnh hoặc panel Automations; nhắn bot là cách phụ.

**Cách 1 — lệnh (chính).** Mở **New terminal** của host VPS trong Orca app (hoặc ssh vào VPS, người dùng `orca`) và dán, đổi `<tên bot>` thành tên bot CoS của bạn:
```
orca automations create --name "Bản tin sáng" --bot "<tên bot>" --trigger "45 7 * * *" --results-to owner --prompt "Gửi tôi bản tin sáng vào Telegram, đúng khuôn: 1) Hôm nay: việc có hạn hôm nay (từ lich-viec.md). 2) Quá hạn: việc quá hạn nếu có. 3) Chờ tôi gật: các thẻ chờ tôi quyết, kèm câu trả lời gợi ý. 4) Một ý tưởng nên làm tuần này (từ so-y-tuong.md) kèm một câu lý do. Dưới 20 dòng. Trước khi viết hãy mở tệp để đo lại. Mục nào không có thì ghi không. Không gửi gì ra ngoài ngoài tin này cho tôi."
```
`"45 7 * * *"` nghĩa là 07:45 mỗi ngày. Chạy lệnh từ **máy tính** đã ghép với VPS thì thêm `--environment <tên server>` (tên bạn đặt ở bước ghép). Xem danh sách: `orca automations list`. Tạm tắt: `orca automations edit <id> --disabled`.

**Cách 2 — trong app (chính).** Chọn bot CoS → **Automations** → tạo mới, lịch 07:45 mỗi ngày, dán nội dung `--prompt` ở trên.

**Cách 3 — nhắn bot (phụ).** Mở chat với bot CoS rồi dán:
```
Mỗi ngày lúc 07:45 giờ Việt Nam, hãy gửi tôi bản tin sáng vào Telegram, đúng khuôn này, dưới 20 dòng:
1. Hôm nay: các việc có hạn hôm nay (từ lich-viec.md).
2. Quá hạn: việc quá hạn, nếu có.
3. Chờ tôi gật: các thẻ đang chờ tôi quyết, kèm câu trả lời gợi ý.
4. Một ý tưởng nên làm tuần này (từ so-y-tuong.md), kèm một câu lý do.
Trước khi viết, mở tệp để đo lại, không dựa vào trí nhớ. Mục nào không có thì ghi «không». Không gửi gì ra ngoài ngoài tin này cho tôi.
```

**Kiểm:** `orca automations list` (hoặc panel Automations của bot) thấy lịch **07:45** (múi giờ VPS là `Asia/Ho_Chi_Minh`). Chạy thử một lần để xem tin về đúng khuôn. Lệnh `automations` đo thật trên VPS ngày 30/12; chưa thử đúng câu lệnh mẫu này.

Muốn đổi giờ hay nội dung: nhắn lại bot «đổi bản tin sáng sang 07:15».
