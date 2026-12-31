# CoS cá nhân (bản trắng) — cách cắm vào VPS

Gồm: `AGENTS.md` (vai CoS, ≤ 40 dòng) · `skills/tiep` · `skills/nhan-viec` · `ban-tin-sang.md`.

## Cắm vào
1. Trong Orca app: bot CoS (mẫu «CoS cá nhân» hay «CoS điều phối») → tab **Files** → xem thư mục làm việc của bot.
2. Mở **New terminal** trên VPS (user `orca`), vào thư mục đó, rồi chép các tệp vào (đường dẫn thay `<thư-mục-bot>` bằng thư mục thật bạn thấy ở Files):
   ```
   cd <thư-mục-bot>
   cp <nơi-tải-skill>/cos-ca-nhan/AGENTS.md .
   ln -sf AGENTS.md CLAUDE.md
   mkdir -p .claude/skills .agents/skills
   cp -r <nơi-tải-skill>/cos-ca-nhan/skills/* .claude/skills/
   cp -r <nơi-tải-skill>/cos-ca-nhan/skills/* .agents/skills/
   touch so-y-tuong.md lich-viec.md quyet-dinh.md
   ```
   (`.claude/skills` cho bot chạy Claude, `.agents/skills` cho bot chạy Codex.)
3. Nhắn bot: «tiếp». Bot phải trả đúng 4 dòng vào · ra · dở · cần gật.
4. Dán đoạn trong `ban-tin-sang.md` vào chat với bot để đặt bản tin sáng.

**Kiểm:** nhắn «ghi ý tưởng: thử làm bản tin tuần» → bot trả một dòng «đã nhận · ý tưởng · chưa làm» và dòng đó xuất hiện trong `so-y-tuong.md`.
