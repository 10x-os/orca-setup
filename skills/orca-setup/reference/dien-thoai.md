# Orca trên điện thoại (bước 4, phần điện thoại)

Điện thoại để: nhắn bot, đọc báo cáo, bấm duyệt, mở terminal khi xa máy. **Không chạy gì trên điện thoại.**

## Cài app «Orca IDE»
- iPhone/iPad: https://apps.apple.com/app/orca-ide/id6766130217
- Android: https://play.google.com/store/apps/details?id=dev.orca.app (hoặc tệp APK ở orca.dev/download/android)

## Ghép bằng QR (khi điện thoại có Tailscale)
1. Điện thoại **bật Tailscale**, cùng tài khoản với VPS.
2. Mã dành cho điện thoại là phần **(b)** `cai-orca.sh` in ra (khung QR + link). Cần mã mới: `curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --ma`
3. App Orca → **Pair** → quét QR (hoặc dán link).

> 📸 **[ẢNH 14]** App Orca trên điện thoại: màn Pair, khoanh đỏ nút quét QR.
> 📸 **[ẢNH 15]** Điện thoại đã ghép: host hiện Connected.

## Dùng khi KHÔNG có Tailscale (4G, mạng lạ) — relay
Cần VPS đã đăng nhập Orca Cloud: `su - orca` rồi `orca-ide auth login`, làm theo link. Sau đó sinh mã relay:
```
orca-ide pair --mobile --relay
```
Tin đi qua máy chủ relay của Orca. Mạng phải cho ra cổng 443 tới `*.onorca.dev`. (Chưa thử trong bản này — nguồn: https://orca.dev/docs/mobile ngày 31/12.)

## Kiểm
Tắt Wi-Fi, bật 4G (Tailscale vẫn bật): app vẫn thấy host. Mở chat với một bot (sau bước 6) nhận được trả lời. Hỏi người dùng kết quả.

## Mất điện thoại
Trên VPS: `su - orca`, `orca-ide pair devices`, rồi `orca-ide pair revoke <id>` cho thiết bị đó. Đồng thời đăng xuất thiết bị khỏi Tailscale ở trang admin.
