# orca-setup — tự dựng Orca (bot làm việc trên VPS) cho người không rành máy
![Sơ đồ 4 ô: VPS, máy tính, điện thoại, Telegram; Tailscale nối ba thiết bị](docs/so-do.svg)

Dành cho đối tác và học viên 10X OS: chủ kênh YouTube, người sáng tạo nội dung, chủ doanh nghiệp nhỏ.

1. **Hướng dẫn đọc tay:** [`docs/HUONG-DAN.md`](docs/HUONG-DAN.md) — từ mua VPS tới nghiệm thu, 2 giờ.
2. **Một dòng cài** (dán vào Browser terminal của VPS Ubuntu, bằng root): `curl -fsSL https://go.10xos.net/cai-orca | bash` — cùng tệp: [`cai-orca.sh`](cai-orca.sh) (link gốc: `https://raw.githubusercontent.com/10x-os/orca-setup/main/cai-orca.sh`). Kiểm tình trạng: thêm `| bash -s -- --kiem`.
3. **Skill cho Claude** [`skills/orca-setup/`](skills/orca-setup/): chép vào `~/.claude/skills/` (Claude Code) hoặc nạp vào Claude Desktop, rồi gõ `/orca-setup`. Claude hỏi bối cảnh và dẫn từng bước; có 3 mẫu bot và CoS cá nhân bản trắng.

Mua VPS (KVM 2 · Ubuntu 24.04 · Singapore): <https://go.10xos.net/hostinger> — đây là **link giới thiệu** của 10X OS; bạn vào thẳng hostinger.com cũng được.
Mã ghép, token, khoá: chỉ dán vào terminal hoặc app Orca, không dán vào chat.
