# Mua VPS Hostinger (bước 1)

Ai chưa có VPS thì làm mục này. Ai đã có VPS Ubuntu 22.04+ / Debian 11+ (≥ 4 GB RAM, ≥ 20 GB đĩa, quyền root): bỏ qua, nhảy sang bước 2.

## Dùng link giới thiệu — nói rõ cho người dùng
👉 https://go.10xos.net/hostinger

> Đây là **link giới thiệu** của 10X OS: bạn mua qua đó thì 10X OS nhận một phần hoa hồng từ Hostinger, bạn thường được giảm giá. Bạn không thích thì vào thẳng hostinger.com cũng được, hướng dẫn vẫn đúng y hệt và 10X OS vẫn hỗ trợ như thường.

Nếu đang ở nước ngoài: trang có thể hiện tiếng Anh và giá đô. Các bước y hệt, chỉ khác chữ trên nút.

## Chọn gói
- **VPS KVM 2**: 2 vCPU · 8 GB RAM · 100 GB đĩa. Đây là gói đề xuất. (Tối thiểu để chạy: 4 GB RAM, 20 GB đĩa; 8 GB để chạy thoải mái nhiều bot.)
- Kỳ hạn: chọn theo ví tiền của bạn. Kỳ dài rẻ hơn mỗi tháng nhưng trả một lần nhiều hơn.
- **Nơi đặt máy: Singapore** (gần Việt Nam nhất).
- Thanh toán bằng thẻ quốc tế (Visa/Mastercard).

> 📸 **[ẢNH 1]** Trang chọn gói VPS của Hostinger — khoanh đỏ gói KVM 2 (2 vCPU, 8 GB RAM, 100 GB).
> 📸 **[ẢNH 2]** Bước chọn nơi đặt máy — khoanh đỏ mục Singapore.

## Chọn hệ điều hành
1. Chọn thẻ **Hệ điều hành** (Operating System) → **Ubuntu 24.04**.
2. **KHÔNG cần** bản «Ubuntu with Docker» hay mẫu cài sẵn ứng dụng. Chọn Ubuntu thuần.
3. Đặt **mật khẩu root** thật dài, **lưu ngay vào nơi an toàn** (trình quản lý mật khẩu). Không gửi vào chat.
4. Bấm tiếp, chờ khoảng 5 phút cho máy dựng xong.

> 📸 **[ẢNH 3]** Danh sách hệ điều hành — khoanh đỏ «Ubuntu 24.04» (bản không kèm Docker).
> 📸 **[ẢNH 4]** Ô đặt mật khẩu root (che mật khẩu).

## Mở cửa sổ gõ lệnh (Browser terminal)
1. Trang quản lý VPS → máy của bạn.
2. Bấm nút **Browser terminal** (có lúc ghi «Terminal»). Một khung nền đen hiện ra, bạn đã là root sẵn.
3. Muốn biết IP của VPS: nằm ngay trang quản lý (dãy số dạng `123.45.67.89`). Chép ra giấy — **không đưa cho ai**.

> 📸 **[ẢNH 5]** Trang quản lý VPS — khoanh đỏ dãy IP và nút Browser terminal.
> 📸 **[ẢNH 6]** Browser terminal đã mở, con trỏ nhấp nháy.

💡 Trong khung này **Ctrl+V có thể không dán được**: bấm chuột phải rồi chọn Paste.

**Kiểm:** gõ `whoami` → thấy `root`; gõ `cat /etc/os-release | head -2` → thấy Ubuntu 24.04. Hỏi người dùng kết quả hai lệnh này rồi mới sang bước 2.
