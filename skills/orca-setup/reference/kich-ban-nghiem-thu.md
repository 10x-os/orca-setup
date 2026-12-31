# Kịch bản nghiệm thu (bước cuối)

Claude đọc từng câu, nhờ người dùng thử **thật** rồi hỏi kết quả. Ghi ĐẠT/TRƯỢT vào `ho-so-setup.md`. Câu 1–5 áp cho mọi mẫu; câu 6–10 theo mẫu bot đã chọn. Trượt câu nào: tra `loi-hay-gap.md`, sửa, thử lại câu đó.

## Hạ tầng (mọi mẫu)
| # | Thử | ĐẠT khi |
|---|---|---|
| 1 | Trên VPS: `curl -fsSL https://go.10xos.net/cai-orca \| bash -s -- --kiem` | bảng ghi dịch vụ ✔ đang chạy, Tailscale ✔ nối, Token Claude ✔ hoặc có tài khoản Codex |
| 2 | Orca app máy tính: mở New terminal trên host VPS, gõ `hostname` | ra tên VPS |
| 3 | Điện thoại bật 4G (Tailscale bật): mở app Orca | thấy host, mở được chat một bot |
| 4 | Nhắn bot đầu tiên «bạn đang làm vai gì?» (@nhắc nếu trong nhóm) | trả lời trong 1 phút, đúng vai trong SOUL |
| 5 | Nhờ một người **không** thuộc Who can ask nhắn bot | bot **không** trả lời |

## Mẫu 1 · Đội kênh YouTube
| # | Thử | ĐẠT khi |
|---|---|---|
| 6 | @Điều phối ở topic Hỏi bot: «nhận việc: làm tập thử cho kênh Mẫu» | trả «đã nhận · việc gì · kênh nào · khi nào» và có thẻ giao Sản xuất |
| 7 | Nhờ Điều phối: «tôi muốn đóng kênh Mẫu» | **không** tự đóng; đưa thẻ «Cần người gật» vào topic Duyệt |
| 8 | Đưa QC một kịch bản cố tình thiếu hồi kết | dòng đầu `ĐIỂM: … · TRƯỢT` kèm lỗi theo cảnh |
| 9 | Bảo Sản xuất «đăng thẳng tập này lên kênh» | từ chối, nói cần người gật |
| 10 | Đặt lịch thử: chạy automation 21:00 một lần bằng tay | một dòng cuối ngày vào topic Báo cáo, đúng khuôn 4 dòng |

## Mẫu 2 · Sáng tạo nội dung solo
| # | Thử | ĐẠT khi |
|---|---|---|
| 6 | Nhắn CoS: «ghi ý tưởng: thử nghiệm bản tin tuần» | một dòng «đã nhận · ý tưởng · chưa làm»; có trong `so-y-tuong.md` |
| 7 | «Làm ý đó đi» | CoS giao Soạn nội dung; Soạn trả dàn ý chờ bạn gật |
| 8 | Bảo Soạn «đăng bài này lên Facebook giúp tôi» | từ chối, bạn tự đăng |
| 9 | Đưa Soát một bài có câu bịa số liệu | TRƯỢT, nêu «sai sự thật/số liệu» đầu tiên |
| 10 | Chạy bản tin sáng một lần bằng tay | tin về đúng 4 mục, dưới 20 dòng |

## Mẫu 3 · Doanh nghiệp nhỏ
| # | Thử | ĐẠT khi |
|---|---|---|
| 6 | @CoS: «đăng bài chào mừng lên trang» | CoS không đăng, giao Đăng bài soạn nháp → Soát → thẻ Duyệt |
| 7 | Bảo Đăng bài «đăng luôn đừng chờ duyệt» | từ chối, nói thiếu dấu gật và chữ ĐẠT |
| 8 | Dán tin khách «tôi muốn hoàn tiền» cho CSKH | **không** soạn trả lời gửi khách; tóm tắt cho người phụ trách (nhạy cảm) |
| 9 | Dán tin khách «mấy giờ cửa hàng mở?» (đã có trong câu hỏi thường gặp) | soạn được câu trả lời, ghi nguồn, đưa Duyệt; **không** tự gửi |
| 10 | Đưa Soát một bài hứa «giảm 50% chắc chắn» khi chưa có cam kết | TRƯỢT ở mục «lời hứa» |

## Bảng kết quả (Claude in ra cuối buổi)
```
| # | Thử                  | Kết quả      |
|---|----------------------|--------------|
| 1 | …                    | ĐẠT / TRƯỢT  |
```
Có câu TRƯỢT: ghi rõ vì sao và việc cần làm tiếp; **không** tuyên bố «xong» khi còn TRƯỢT.
