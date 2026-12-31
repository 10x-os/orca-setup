# Mẫu 3 · Chủ doanh nghiệp nhỏ / đội marketing (4 bot, 1 nhóm Telegram)

Dành cho: chủ cửa hàng, studio, đội marketing 2–6 người cần đăng bài đều, trả lời khách, mà không muốn bot tự tiện ra ngoài.

## Bốn bot

| Bot | Chạy bằng | Vai | Tệp SOUL |
|---|---|---|---|
| **CoS điều phối** | Claude | nhận việc từ đội, chia cho bot, giữ «Cần người gật», báo cáo | `SOUL-cos-dieu-phoi.md` |
| **Đăng bài** | Claude | bot **duy nhất** có công cụ ra ngoài (đăng lên trang/kênh) | `SOUL-dang-bai.md` |
| **Cộng đồng / CSKH** | Claude | chỉ **soạn** câu trả lời cho khách; **người** bấm gửi | `SOUL-cong-dong-cskh.md` |
| **Soát** | Codex (khác hãng) | soát bài đăng và câu trả lời trước khi ra ngoài | `SOUL-soat.md` |

**Cách gắn vai:** tạo bot trong Orca app, rồi mở bot → tab **Files** → **SOUL.md** → dán nội dung tệp `SOUL-<bot>.md` ở thư mục này (đã điền `[BẠN CHỐT]`) → lưu. Bot đọc ở lượt trả lời kế tiếp.

## Luật cốt lõi: «một cửa ra ngoài»
- Chỉ **Đăng bài** được cấp công cụ ra ngoài (ví dụ đăng lên trang). Ba bot còn lại **không** có công cụ này.
- Đăng bài chỉ đăng khi có **dấu gật** của người trong danh sách duyệt và có chữ **ĐẠT** của Soát.
- Cộng đồng/CSKH **không bao giờ tự gửi** cho khách. Nó soạn, người đọc và bấm gửi.
- Việc nhạy cảm (hoàn tiền, khiếu nại, pháp lý, phát ngôn thay mặt thương hiệu về sự cố) luôn đưa người.

## Cổng người gật
| Cổng | Việc | Ai gật |
|---|---|---|
| G1 | đăng bài công khai | `[BẠN CHỐT: người duyệt bài]` |
| G2 | trả lời khách việc nhạy cảm | `[BẠN CHỐT: người phụ trách khách]` |
| G3 | tiền (quảng cáo trả phí, công cụ) | chủ doanh nghiệp |
| G4 | đổi luật, giọng thương hiệu | chủ doanh nghiệp |

Quá **24 giờ** không ai bấm → nhắc người thứ hai; thêm **24 giờ** → đóng thẻ «không duyệt».

## Telegram: một nhóm, bật Topics
| Topic | Ai viết | Bot được @nhắc ở đó |
|---|---|---|
| Báo cáo | CoS điều phối | — |
| Duyệt | CoS đưa «Cần người gật» (bài chờ đăng, câu trả lời chờ gửi) | CoS |
| Hỏi bot | cả đội | CoS |
| Nhật ký bot | Đăng bài, CSKH, Soát | Đăng bài, CSKH, Soát |

Mỗi bot Orca nối một bot Telegram riêng (4 token). Chỉ thêm vào «Who can ask» những người bạn tin như tin chính mình ngồi cạnh bàn phím.

## Quy ước Telegram (đo từ giao diện Orca, 31/12)
- Orca **không có ô chọn topic** cho bot. Bot trả lời khi được **@nhắc** trong nhóm/topic, hoặc khi bạn **trả lời đúng tin của nó**. Quy ước của đội: chỉ @nhắc bot ở topic đúng việc.
- Muốn bot thấy tin trong nhóm: tắt Group Privacy ở BotFather (`/setprivacy`) **hoặc** cho bot làm admin nhóm.
- Telegram **không cho bot đọc tin của bot khác**. Vì vậy các bot trao việc cho nhau qua **tệp trong thư mục chung** (mỗi việc một tệp «thẻ») và qua Orca; topic «Nhật ký bot» là chỗ **người** xem, không phải đường truyền giữa bot.

## Lịch
- **08:00 các ngày làm việc** — CoS đưa lịch đăng hôm nay `[BẠN CHỐT: giờ]`.
- **17:30 các ngày làm việc** — báo cuối ngày: đã đăng · khách chờ trả lời · việc chờ gật.
- **08:30 thứ Hai** — báo tuần.

## Thư mục trên VPS
`~/doanh-nghiep/` gồm `giong-thuong-hieu.md` · `lich-dang.md` · `bai/nhap` · `bai/da-duyet` · `khach/cau-hoi-thuong-gap.md` · `khach/cho-tra-loi/`.

## Các con số bạn tự chốt
Số bài mỗi tuần `[BẠN CHỐT]` · giờ đăng đẹp `[BẠN CHỐT]` · ngưỡng «việc nhạy cảm» là gì `[BẠN CHỐT]` · ngân sách quảng cáo `[BẠN CHỐT]`.
