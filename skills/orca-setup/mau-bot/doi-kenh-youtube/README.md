# Mẫu 1 · Đội kênh YouTube faceless (3 bot, 1 nhóm Telegram)

Dành cho: đội 2–5 người vận hành một hay nhiều kênh YouTube không lộ mặt. Bot lo điều phối, làm tập, chấm tập; **người giữ quyết định**.

## Ba bot

| Bot | Chạy bằng | Vai | Tệp SOUL |
|---|---|---|---|
| **Điều phối kênh** | Claude | nhận tin của đội, chia việc, giữ danh sách «Cần người gật», ghi sổ kênh, báo cuối ngày và đầu tuần | `SOUL-dieu-phoi-kenh.md` |
| **Sản xuất** | Claude | làm tập: kịch bản → bảng cảnh → giọng → hình → phiếu dựng → gói đăng | `SOUL-san-xuat.md` |
| **QC kênh** | Codex (khác hãng) | chấm tập theo thang 100 điểm, không viết lại | `SOUL-qc-kenh.md` |

Vì sao QC dùng hãng khác: cùng một hãng thì hay bỏ sót đúng lỗi mà bản thân nó hay mắc.

**Cách gắn vai:** tạo bot trong Orca app, rồi mở bot → tab **Files** → **SOUL.md** → dán nội dung tệp `SOUL-<bot>.md` ở thư mục này (đã điền `[BẠN CHỐT]`) → lưu. Bot đọc ở lượt trả lời kế tiếp.

## Cấm (mỗi bot chép khối «Never» trong SOUL của mình)
- Không bot nào **đăng công khai**, **mở/đóng kênh**, **tiêu tiền**, **đổi luật/ngưỡng**. Bốn việc này chỉ người gật.
- Chỉ **Điều phối kênh** được ghi `danh-muc-kenh.csv` và `TRANG-THAI.md`. Hai bot kia chỉ đọc.
- QC không sửa tệp, chỉ chấm.

## Cổng người gật (Điều phối đưa vào topic Duyệt)
| Cổng | Việc | Ai gật |
|---|---|---|
| C1 | mở / đóng kênh | người giữ kênh `[BẠN CHỐT: tên người]` |
| C2 | tiền (giọng, công cụ, quảng cáo) | chủ đội |
| C3 | đăng công khai | người giữ kênh đó |
| C4 | đổi luật, ngưỡng, thang chấm | chủ đội |

Quá **24 giờ** chưa ai bấm ⇒ Điều phối chuyển sang người thứ hai; thêm **24 giờ** ⇒ đóng thẻ «không duyệt» và ghi vào Nhật ký bot.

## Telegram: một nhóm, bật Topics, 4 topic
| Topic | Ai viết | Bot được @nhắc ở đó |
|---|---|---|
| Báo cáo | Điều phối (cuối ngày, đầu tuần) | — (người đọc) |
| Duyệt | Điều phối đưa «Cần người gật» | Điều phối |
| Hỏi bot | đội hỏi tự do | Điều phối |
| Nhật ký bot | Sản xuất, QC ghi thẻ | Sản xuất, QC |

Mỗi bot Orca nối **một bot Telegram riêng** (3 token từ BotFather). «Who can ask» của Điều phối: người trong đội.

## Quy ước Telegram (đo từ giao diện Orca, 31/12)
- Orca **không có ô chọn topic** cho bot. Bot trả lời khi được **@nhắc** trong nhóm/topic, hoặc khi bạn **trả lời đúng tin của nó**. Quy ước của đội: chỉ @nhắc bot ở topic đúng việc.
- Muốn bot thấy tin trong nhóm: tắt Group Privacy ở BotFather (`/setprivacy`) **hoặc** cho bot làm admin nhóm.
- Telegram **không cho bot đọc tin của bot khác**. Vì vậy các bot trao việc cho nhau qua **tệp trong thư mục chung** (mỗi việc một tệp «thẻ») và qua Orca; topic «Nhật ký bot» là chỗ **người** xem, không phải đường truyền giữa bot.

## Lịch (cài ở tab Automations của Điều phối)
- **21:00 mỗi ngày** — một dòng cuối ngày cho mỗi kênh → topic Báo cáo.
- **07:30 thứ Hai** — báo tuần: số tập xong, kẹt ở đâu, việc chờ gật → topic Báo cáo.

## Thư mục dữ liệu trên VPS
`~/kenh/` gồm `danh-muc-kenh.csv` · `ho-so/<kênh>/` · `TRANG-THAI.md` · `hang-render/cho` · `hang-render/xong` · `TIEU-CHI-QC.md`.

## Các con số bạn phải tự chốt
Điểm đạt `[BẠN CHỐT]` (gợi ý 80/100) · số vòng sửa tối đa `[BẠN CHỐT]` (gợi ý 2) · số tập mỗi tuần mỗi kênh `[BẠN CHỐT]` · ngân sách tháng `[BẠN CHỐT]`. Skill không điền thay bạn.
