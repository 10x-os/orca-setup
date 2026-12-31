# Orca app trên máy tính — ghép vào VPS (bước 4)

App là «màn hình điều khiển». Mọi việc thật chạy trên VPS; tắt máy tính, bot vẫn chạy.

## Cài app
- Tải ở https://orca.dev (Mac · Windows · Linux). Cài, mở, đăng nhập tài khoản Orca khi app yêu cầu.
- Máy tính phải **đang bật Tailscale** (cùng tài khoản với VPS).
- Windows: ghép vào server Linux bình thường. Chỉ **không** dùng Windows làm server.

## Ghép
1. Trên VPS, `cai-orca.sh` đã in **mã ghép máy tính** (dòng bắt đầu `orca://pair?…`). Cần mã mới: dán
   `curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --ma`
2. Orca app → **Settings → Remote Orca Servers → Add Server**.
3. Dán dòng `orca://pair?…`, đặt tên dễ nhớ (ví dụ `vps-orca`), bấm Add.

🔴 Dòng ghép **là chìa khoá vào VPS**: chỉ dán vào app, **không** gửi vào nhóm chat, **không** chụp màn hình đăng đi.

> 📸 **[ẢNH 12]** Orca app: Settings → Remote Orca Servers → Add Server — khoanh đỏ ô dán mã (để trống).
> 📸 **[ẢNH 13]** Cột trái Orca app hiện host đã ghép, trạng thái Connected.

## Kiểm
Cột trái app hiện host vừa đặt tên; mở **New terminal** trên host đó, gõ `hostname` → ra tên VPS. Hỏi người dùng kết quả.

## Thêm người thứ hai trong đội
Trên VPS chạy lại `... --ma` (mã **mới** mỗi lần). Người đó làm các bước trên với máy của họ (họ cũng cần Tailscale cùng tài khoản hoặc được mời vào mạng của bạn).

## Xem và thu hồi thiết bị
Trên VPS: `su - orca` rồi `orca-ide pair devices`. Thu hồi: `orca-ide pair revoke <id>`.
