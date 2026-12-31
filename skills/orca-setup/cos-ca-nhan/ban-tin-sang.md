# Bản tin sáng 07:45 — mẫu automation

Orca tạo automation **qua chat với bot** (không có nút riêng). Mở chat với bot CoS rồi dán nguyên đoạn dưới đây:

```
Mỗi ngày lúc 07:45 giờ Việt Nam, hãy gửi tôi bản tin sáng vào Telegram, đúng khuôn này, dưới 20 dòng:
1. Hôm nay: các việc có hạn hôm nay (từ lich-viec.md).
2. Quá hạn: việc quá hạn, nếu có.
3. Chờ tôi gật: các thẻ đang chờ tôi quyết, kèm câu trả lời gợi ý.
4. Một ý tưởng nên làm tuần này (từ so-y-tuong.md), kèm một câu lý do.
Trước khi viết, mở tệp để đo lại, không dựa vào trí nhớ. Mục nào không có thì ghi «không». Không gửi gì ra ngoài ngoài tin này cho tôi.
```

Sau đó: mở panel automation của bot → xác nhận lịch hiển thị **07:45** (kiểm múi giờ VPS là `Asia/Ho_Chi_Minh`). Bấm chạy thử một lần để xem tin về đúng khuôn.

Muốn đổi giờ hay nội dung: nhắn lại bot «đổi bản tin sáng sang 07:15».
