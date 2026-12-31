#!/usr/bin/env bash
# cai-orca.sh — dựng Orca server trên VPS Ubuntu/Debian của bạn, từng bước, bằng tiếng Việt.
#
# Dán MỘT dòng này vào Browser terminal của VPS (đang là root):
#   curl -fsSL https://go.10xos.net/cai-orca | bash
# Hoặc dùng link gốc trên GitHub (cùng một tệp):
#   curl -fsSL https://raw.githubusercontent.com/10x-os/orca-setup/main/cai-orca.sh | bash
#
# Việc khác:
#   ... | bash -s -- --kiem        in bảng trạng thái (dịch vụ, Tailscale, tài khoản AI, số bot)
#   ... | bash -s -- --ma          in lại mã ghép máy tính + điện thoại (mã mới)
#   ... | bash -s -- --dat-token-claude   dán token Claude vào máy (gõ ẩn, không để lại lịch sử)
#
# Luật của tệp này:
#   · Mã ghép, token, link đăng nhập chỉ in ra MÀN HÌNH, không bao giờ ghi vào tệp nhật ký.
#   · Chạy lại bao nhiêu lần cũng không hỏng thứ đã có.
#   · Mọi lỗi đều nói cách sửa bằng tiếng Việt.
#
# Biến chỉ dùng để thử trong Docker (VPS thật đừng đặt):
#   CAI_ORCA_KHONG_SYSTEMD=1   bỏ qua systemd + bước chờ đăng nhập Tailscale
#   CAI_ORCA_IP_TEST=100.64.0.1  IP giả thay cho IP Tailscale khi thử
#   CAI_ORCA_BO_QUA_MAY=1      bỏ qua phép kiểm RAM/đĩa (chỉ để thử)

set -euo pipefail
export LC_ALL=C.UTF-8 2>/dev/null || true

# ── Hằng số ─────────────────────────────────────────────────────────────────────────────────────
USER_ORCA="orca"
HOME_ORCA="/home/${USER_ORCA}"
LINK_CAI_ORCA="https://github.com/stablyai/orca/releases/latest/download/install-orca-server.sh"
RAM_TOI_THIEU_MB=3500        # gói «4 GB» khai ~3.800–3.900 MB
RAM_KHUYEN_MB=7000           # gói «8 GB» khai ~7.800–7.900 MB
DIA_TOI_THIEU_GB=20
CHO_TAILSCALE_GIAY=600
NHAT_KY="/var/log/cai-orca.log"
KHONG_SYSTEMD="${CAI_ORCA_KHONG_SYSTEMD:-0}"
IP_TS=""

# ── In ra ───────────────────────────────────────────────────────────────────────────────────────
# Nhật ký chỉ nhận các dòng trạng thái do hàm dưới đây in. Bí mật đi qua `man_hinh`, không qua nhật ký.
ghi_nk() { { umask 077; printf '[%s] %s\n' "$(date '+%F %T')" "$*" >>"$NHAT_KY"; } 2>/dev/null || true; }
noi()    { printf '%s\n' "$*"; ghi_nk "$*"; }
buoc()   { printf '\n▶ %s\n' "$*"; ghi_nk "▶ $*"; }
ok()     { printf '  ✔ %s\n' "$*"; ghi_nk "OK $*"; }
canh()   { printf '  ⚠ %s\n' "$*"; ghi_nk "CANH BAO $*"; }
man_hinh() { printf '%s\n' "$*"; }   # CHỈ màn hình: mã ghép, link đăng nhập

loi() {
  printf '\n  ✘ %s\n' "$1" >&2
  ghi_nk "LOI $1"
  shift || true
  if [ $# -gt 0 ]; then
    printf '\n  Cách sửa:\n' >&2
    printf '   · %s\n' "$@" >&2
  fi
  printf '\n  Sửa xong, dán lại đúng dòng cài ban đầu — chạy lại không mất gì.\n' >&2
  exit 1
}

co_lenh() { command -v "$1" >/dev/null 2>&1; }

# Chạy một lệnh dưới user orca, có đủ biến để `systemctl --user` hoạt động qua su/runuser.
chay_orca() {
  local uid; uid=$(id -u "$USER_ORCA")
  ( cd "$HOME_ORCA" && runuser -u "$USER_ORCA" -- env \
      HOME="$HOME_ORCA" \
      PATH="$HOME_ORCA/.local/bin:$PATH" \
      XDG_RUNTIME_DIR="/run/user/$uid" \
      DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$uid/bus" \
      "$@" )
}

# ── Bước 1: kiểm máy ────────────────────────────────────────────────────────────────────────────
kiem_may() {
  buoc "Bước 1/9 · Kiểm máy chủ"

  [ "$(id -u)" -eq 0 ] || loi "Lệnh này phải chạy bằng quyền root." \
      "Trong Browser terminal của Hostinger bạn đã là root sẵn — dán lệnh ở đó." \
      "Nếu đang ở máy khác: gõ «sudo -i» rồi dán lại."
  [ "$(uname -s)" = "Linux" ] || loi "Máy này không phải Linux." \
      "Dán lệnh này TRÊN VPS (Ubuntu), không phải trên máy tính cá nhân."

  local id="" ver="" major
  if [ -r /etc/os-release ]; then
    # shellcheck disable=SC1091
    id=$(. /etc/os-release && printf '%s' "${ID:-}")
    # shellcheck disable=SC1091
    ver=$(. /etc/os-release && printf '%s' "${VERSION_ID:-0}")
  fi
  major="${ver%%.*}"
  case "$id" in
    ubuntu) [ "${major:-0}" -ge 22 ] || loi "Ubuntu $ver quá cũ (cần 22.04 trở lên)." \
              "Trong trang quản lý Hostinger: Hệ điều hành → Đổi hệ điều hành → Ubuntu 24.04." ;;
    debian) [ "${major:-0}" -ge 11 ] || loi "Debian $ver quá cũ (cần 11 trở lên)." \
              "Đổi hệ điều hành của VPS sang Ubuntu 24.04." ;;
    *) loi "Hệ điều hành «${id:-không rõ}» chưa được hỗ trợ (cần Ubuntu 22.04+ hoặc Debian 11+)." \
              "Đổi hệ điều hành của VPS sang Ubuntu 24.04 (chọn «Ubuntu 24.04», KHÔNG cần bản kèm Docker)." ;;
  esac
  ok "Hệ điều hành: ${id} ${ver}"

  if [ "${CAI_ORCA_BO_QUA_MAY:-0}" = "1" ]; then
    canh "Bỏ qua phép kiểm RAM và đĩa (chế độ thử)."
    return 0
  fi

  local ram dia
  ram=$(awk '/MemTotal/{print int($2/1024)}' /proc/meminfo)
  [ "${ram:-0}" -ge "$RAM_TOI_THIEU_MB" ] || loi "VPS chỉ có ${ram} MB bộ nhớ (RAM), cần ít nhất 4 GB." \
      "Nâng gói VPS lên KVM 2 (2 CPU · 8 GB RAM · 100 GB đĩa) rồi chạy lại."
  if [ "$ram" -lt "$RAM_KHUYEN_MB" ]; then
    canh "RAM ${ram} MB: chạy được nhưng chật. Gói khuyên dùng là 8 GB (KVM 2)."
  else
    ok "Bộ nhớ (RAM): ${ram} MB"
  fi

  dia=$(df -Pk / | awk 'NR==2{print int($4/1048576)}')
  [ "${dia:-0}" -ge "$DIA_TOI_THIEU_GB" ] || loi "Ổ đĩa chỉ còn ${dia} GB trống, cần ít nhất ${DIA_TOI_THIEU_GB} GB." \
      "Xoá bớt tệp trên VPS, hoặc nâng gói lên ổ lớn hơn."
  ok "Ổ đĩa còn trống: ${dia} GB"

  curl -fsS --max-time 15 -o /dev/null https://github.com 2>/dev/null || loi "VPS không ra được Internet (không mở được github.com)." \
      "Thử: ping -c2 1.1.1.1" \
      "Thông mà vẫn báo câu này thì nhắn hỗ trợ của Hostinger."
  ok "Ra được Internet"
}

# ── Bước 2: apt ─────────────────────────────────────────────────────────────────────────────────
cap_nhat_apt() {
  buoc "Bước 2/9 · Cập nhật hệ thống (vài phút, màn hình đứng im là bình thường)"
  export DEBIAN_FRONTEND=noninteractive NEEDRESTART_MODE=a
  apt-get update -qq >/dev/null || loi "Không chạy được «apt-get update»." \
      "Có thể một tiến trình apt khác đang chạy: chờ 2 phút rồi dán lại." \
      "Vẫn lỗi: chạy «apt-get update» riêng, chép dòng lỗi gửi hỗ trợ."
  apt-get install -y -qq curl ca-certificates gnupg tar xz-utils util-linux dbus-user-session >/dev/null \
    || loi "Không cài được các gói nền (curl, gnupg, dbus…)." \
       "Chạy riêng: apt-get install -y curl ca-certificates gnupg dbus-user-session rồi đọc dòng lỗi."
  ok "Gói nền đã sẵn sàng"
}

# ── Bước 3: user orca ───────────────────────────────────────────────────────────────────────────
tao_user() {
  buoc "Bước 3/9 · Tạo người dùng «${USER_ORCA}» (Orca không chịu chạy bằng root)"
  if id "$USER_ORCA" >/dev/null 2>&1; then
    ok "Người dùng ${USER_ORCA} đã có từ lần trước"
  else
    adduser --disabled-password --gecos "" "$USER_ORCA" >/dev/null 2>&1 \
      || useradd -m -s /bin/bash "$USER_ORCA" \
      || loi "Không tạo được người dùng ${USER_ORCA}." "Chạy riêng: adduser ${USER_ORCA} rồi dán lại."
    ok "Đã tạo người dùng ${USER_ORCA}"
  fi

  if [ "$KHONG_SYSTEMD" = "1" ]; then
    canh "Chế độ thử: bỏ qua loginctl enable-linger."
  else
    loginctl enable-linger "$USER_ORCA" || loi "Không bật được «linger» cho ${USER_ORCA}." \
        "Chạy riêng: loginctl enable-linger ${USER_ORCA} và đọc dòng lỗi." \
        "Không có linger thì sau khi khởi động lại VPS, bot sẽ chết."
    ok "Đã bật linger (VPS khởi động lại, Orca tự sống lại)"
  fi

  if [ "$(cat /etc/timezone 2>/dev/null || true)" = "Asia/Ho_Chi_Minh" ]; then
    ok "Múi giờ: Asia/Ho_Chi_Minh"
  elif timedatectl set-timezone Asia/Ho_Chi_Minh >/dev/null 2>&1; then
    ok "Đã đặt múi giờ Asia/Ho_Chi_Minh"
  elif [ -e /usr/share/zoneinfo/Asia/Ho_Chi_Minh ] || apt-get install -y -qq tzdata >/dev/null 2>&1; then
    ln -sf /usr/share/zoneinfo/Asia/Ho_Chi_Minh /etc/localtime
    printf 'Asia/Ho_Chi_Minh\n' >/etc/timezone
    ok "Đã đặt múi giờ Asia/Ho_Chi_Minh (không qua timedatectl)"
  else
    canh "Chưa đặt được múi giờ — lịch 21:00 của bot có thể lệch giờ. Chạy: timedatectl set-timezone Asia/Ho_Chi_Minh"
  fi
}

# ── Bước 4: Node + Claude Code + Codex ──────────────────────────────────────────────────────────
cai_node_va_ai() {
  buoc "Bước 4/9 · Cài Node 22, Claude Code, Codex (toàn máy)"
  local nv=0
  co_lenh node && nv=$(node -v | sed 's/^v//; s/\..*//')
  if [ "${nv:-0}" -ge 22 ]; then
    ok "Node đã có: $(node -v)"
  else
    curl -fsSL https://deb.nodesource.com/setup_22.x | bash - >/dev/null 2>&1 \
      || loi "Không thêm được kho Node 22 của NodeSource." \
         "Kiểm Internet của VPS rồi dán lại." \
         "Vẫn lỗi: chạy riêng «curl -fsSL https://deb.nodesource.com/setup_22.x | bash -» và đọc dòng lỗi."
    apt-get install -y -qq nodejs >/dev/null || loi "Không cài được Node 22." "Chạy riêng: apt-get install -y nodejs"
    ok "Đã cài Node $(node -v)"
  fi

  npm install -g @anthropic-ai/claude-code @openai/codex >/dev/null 2>&1 \
    || loi "Không cài được Claude Code / Codex bằng npm." \
       "Chạy riêng: npm install -g @anthropic-ai/claude-code @openai/codex rồi đọc dòng lỗi." \
       "Lỗi «EACCES» nghĩa là bạn không phải root: gõ «sudo -i» rồi dán lại."
  { co_lenh claude && co_lenh codex; } || loi "Cài xong mà không thấy lệnh claude/codex." "Đóng Browser terminal, mở lại, dán lại dòng cài."
  ok "Claude Code $(claude --version 2>/dev/null | head -n1) · Codex $(codex --version 2>/dev/null | head -n1)"
}

# ── Bước 5: Tailscale ───────────────────────────────────────────────────────────────────────────
ip_tailscale() { tailscale ip -4 2>/dev/null | head -n1 | grep -E '^100\.' || true; }

cai_tailscale() {
  buoc "Bước 5/9 · Tailscale (mạng riêng nối VPS, máy tính, điện thoại)"
  if ! co_lenh tailscale; then
    curl -fsSL https://tailscale.com/install.sh | sh >/dev/null 2>&1 \
      || loi "Không cài được Tailscale." \
         "Chạy riêng: curl -fsSL https://tailscale.com/install.sh | sh rồi đọc dòng lỗi."
    ok "Đã cài Tailscale"
  else
    ok "Tailscale đã có"
  fi

  if [ "$KHONG_SYSTEMD" = "1" ]; then
    IP_TS="${CAI_ORCA_IP_TEST:-100.64.0.1}"
    canh "Chế độ thử: KHÔNG chạy «tailscale up». Dùng IP giả ${IP_TS}."
    return 0
  fi

  IP_TS=$(ip_tailscale)
  if [ -n "$IP_TS" ]; then
    ok "Tailscale đã nối, IP của VPS: ${IP_TS}"
    return 0
  fi

  systemctl enable --now tailscaled >/dev/null 2>&1 || true
  local tmp; tmp=$(mktemp /run/cai-orca-ts.XXXXXX); chmod 600 "$tmp"
  tailscale up >"$tmp" 2>&1 &
  local pid=$! da_in_link=0 giay=0 url
  noi "  Đang chờ bạn đăng nhập Tailscale (tối đa $((CHO_TAILSCALE_GIAY / 60)) phút)..."
  while [ "$giay" -lt "$CHO_TAILSCALE_GIAY" ]; do
    IP_TS=$(ip_tailscale)
    [ -n "$IP_TS" ] && break
    if [ "$da_in_link" -eq 0 ]; then
      url=$(grep -Eo 'https://login\.tailscale\.com/[A-Za-z0-9/_.-]+' "$tmp" 2>/dev/null | head -n1 || true)
      if [ -n "$url" ]; then
        man_hinh ""
        man_hinh "  ┌──────────────────────────────────────────────────────────────┐"
        man_hinh "  │  VIỆC CỦA BẠN BÂY GIỜ: mở link dưới đây trên ĐIỆN THOẠI     │"
        man_hinh "  │  hoặc MÁY TÍNH, đăng nhập Tailscale, bấm «Connect».          │"
        man_hinh "  │  Dùng cùng tài khoản này cho cả 3 thiết bị sau này.          │"
        man_hinh "  └──────────────────────────────────────────────────────────────┘"
        man_hinh ""
        man_hinh "     $url"
        man_hinh ""
        man_hinh "  (Cửa sổ này sẽ tự đi tiếp khi bạn bấm xong. Đừng đóng cửa sổ.)"
        da_in_link=1
      elif ! kill -0 "$pid" 2>/dev/null; then
        # tailscale up đã thoát mà chưa có link, chưa có IP
        if grep -qi 'failed to connect to local tailscaled\|not running' "$tmp"; then
          rm -f "$tmp"
          loi "Dịch vụ Tailscale trên VPS chưa chạy." "Chạy: systemctl enable --now tailscaled rồi dán lại."
        fi
      fi
    fi
    sleep 3; giay=$((giay + 3))
  done
  kill "$pid" 2>/dev/null || true
  rm -f "$tmp"
  [ -n "$IP_TS" ] || loi "Hết ${CHO_TAILSCALE_GIAY} giây mà chưa thấy bạn đăng nhập Tailscale." \
      "Dán lại đúng dòng cài, đợi link mới hiện ra, mở link và bấm Connect ngay." \
      "Link chết thì chạy riêng: tailscale up  rồi mở link nó in."
  ok "Tailscale đã nối, IP của VPS: ${IP_TS}"
}

# ── Bước 6: Orca server ─────────────────────────────────────────────────────────────────────────
cai_orca_server() {
  buoc "Bước 6/9 · Cài Orca server (chạy dưới người dùng ${USER_ORCA})"
  if [ -x "$HOME_ORCA/.local/bin/orca-ide" ]; then
    ok "Orca server đã có từ lần trước — giữ nguyên"
    return 0
  fi
  chay_orca sh -c "curl -fsSL '$LINK_CAI_ORCA' | sh" >/dev/null 2>&1 \
    || loi "Không cài được Orca server." \
       "Chạy thử riêng: su - ${USER_ORCA} rồi dán: curl -fsSL ${LINK_CAI_ORCA} | sh" \
       "Báo «Refusing to run as root» nghĩa là bạn chạy nhầm bằng root — chỉ cần dán lại dòng cài ban đầu."
  [ -x "$HOME_ORCA/.local/bin/orca-ide" ] || loi "Cài xong mà không thấy lệnh orca-ide." "Dán lại dòng cài ban đầu."
  ok "Đã cài Orca server $(chay_orca orca-ide --version 2>/dev/null | head -n1)"
}

# ── Bước 7: dịch vụ ─────────────────────────────────────────────────────────────────────────────
dung_dich_vu() {
  buoc "Bước 7/9 · Bật Orca thành dịch vụ chạy 24/7 (chỉ nghe trên mạng Tailscale)"
  if [ "$KHONG_SYSTEMD" = "1" ]; then
    canh "Chế độ thử: chỉ kiểm lệnh bằng --dry-run, KHÔNG bật dịch vụ thật."
    chay_orca orca-ide serve service install --bind "$IP_TS" --pairing-address "$IP_TS" --refuse-public --dry-run >/dev/null \
      || loi "Lệnh «serve service install --dry-run» báo lỗi."
    ok "Lệnh dịch vụ hợp lệ (chưa bật vì chế độ thử)"
    return 0
  fi

  local uid n=0; uid=$(id -u "$USER_ORCA")
  systemctl start "user@${uid}.service" >/dev/null 2>&1 || true
  while [ ! -S "/run/user/${uid}/bus" ] && [ "$n" -lt 30 ]; do sleep 1; n=$((n + 1)); done
  [ -S "/run/user/${uid}/bus" ] || loi "Phiên hệ thống của ${USER_ORCA} chưa sẵn sàng." \
      "Chạy: loginctl enable-linger ${USER_ORCA}  rồi  systemctl start user@${uid}.service" \
      "Vẫn lỗi: khởi động lại VPS trong trang Hostinger rồi dán lại dòng cài."

  chay_orca orca-ide serve service install --bind "$IP_TS" --pairing-address "$IP_TS" --refuse-public >/dev/null \
    || loi "Không bật được dịch vụ Orca." \
       "Chạy riêng: su - ${USER_ORCA} rồi: orca-ide serve service install --bind ${IP_TS} --pairing-address ${IP_TS} --refuse-public" \
       "Báo «Needs the Orca app»: gửi dòng lỗi cho người hỗ trợ."
  chay_orca systemctl --user daemon-reload >/dev/null 2>&1 || true
  chay_orca systemctl --user enable --now orca-serve >/dev/null 2>&1 || true

  n=0
  until [ "$(chay_orca systemctl --user is-active orca-serve 2>/dev/null || true)" = "active" ]; do
    n=$((n + 1))
    [ "$n" -le 30 ] || loi "Dịch vụ orca-serve không lên («systemctl --user is-active orca-serve» khác «active»)." \
        "Xem nhật ký: su - ${USER_ORCA} rồi: journalctl --user -u orca-serve -n 30 --no-pager" \
        "Chụp màn hình đoạn đó gửi vào topic «Hỏi bot» kèm chữ «setup»."
    sleep 2
  done
  ok "Dịch vụ orca-serve đang chạy (active)"
}

# ── Bước 8: in mã ghép ──────────────────────────────────────────────────────────────────────────
in_ma_ghep() {
  buoc "Bước 8/9 · Tạo mã ghép cho máy tính và điện thoại"
  if [ "$KHONG_SYSTEMD" = "1" ]; then
    canh "Chế độ thử: dịch vụ chưa chạy nên KHÔNG tạo mã ghép."
    return 0
  fi
  local n=0 st=""
  while :; do
    st=$(chay_orca orca-ide status --json 2>/dev/null || true)
    case "$st" in *'"reachable": true'*|*'"reachable":true'*) break ;; esac
    n=$((n + 1))
    [ "$n" -le 30 ] || loi "Orca chạy rồi nhưng chưa trả lời (chờ 60 giây)." \
        "Chờ thêm 1 phút rồi chạy: curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --ma"
    sleep 2
  done

  man_hinh ""
  man_hinh "  ══ (a) MÃ GHÉP MÁY TÍNH ══  dán vào Orca app → Settings → Remote Orca Servers → Add Server"
  man_hinh "  Đây là CHÌA KHOÁ vào VPS: chỉ dán vào app trên máy bạn. KHÔNG gửi vào chat, KHÔNG chụp màn hình đăng lên đâu."
  chay_orca orca-ide pair --rotate --address "$IP_TS" || canh "Không in được mã ghép máy tính. Chạy lại sau: ... | bash -s -- --ma"
  man_hinh ""
  man_hinh "  ══ (b) MÃ GHÉP ĐIỆN THOẠI ══  mở app Orca trên điện thoại → Pair → quét QR hoặc dán link"
  man_hinh "  (Điện thoại phải đang bật Tailscale, cùng tài khoản với VPS.)"
  chay_orca orca-ide pair --mobile --address "$IP_TS" || canh "Không in được mã ghép điện thoại. Chạy lại sau: ... | bash -s -- --ma"
}

in_viec_con_lai() {
  man_hinh ""
  man_hinh "  ══ (c) HAI VIỆC ĐĂNG NHẬP AI — làm SAU khi ghép xong app ══"
  man_hinh "  Claude (cần token): trên MÁY TÍNH của bạn gõ  claude setup-token  rồi đăng nhập, copy token."
  man_hinh "     Quay lại cửa sổ gõ lệnh của VPS, dán:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --dat-token-claude"
  man_hinh "     Máy sẽ hỏi token (gõ ẩn, không hiện chữ) — dán token vào đó, Enter."
  man_hinh "  Codex (cần gói ChatGPT có Codex): dán lần lượt hai dòng:"
  man_hinh "     su - ${USER_ORCA}"
  man_hinh "     orca-ide account add --agent codex"
  man_hinh "     Máy in một mã ngắn; mở https://auth.openai.com/codex/device trên máy tính, nhập mã."
  man_hinh ""
  man_hinh "  Kiểm bất cứ lúc nào:  curl -fsSL https://go.10xos.net/cai-orca | bash -s -- --kiem"
}

# ── Bảng trạng thái (--kiem) ────────────────────────────────────────────────────────────────────
bang_trang_thai() {
  [ "$(id -u)" -eq 0 ] || loi "Chạy bằng root nhé." "Gõ «sudo -i» rồi dán lại."
  id "$USER_ORCA" >/dev/null 2>&1 || loi "Chưa cài gì cả (chưa có người dùng ${USER_ORCA})." "Dán dòng cài đầy đủ trước."
  local dv ts so_tk so_bot kq
  dv=$(chay_orca systemctl --user is-active orca-serve 2>/dev/null || true); dv="${dv:-không rõ}"
  ts=$(ip_tailscale 2>/dev/null || true)
  kq=$(chay_orca orca-ide account list 2>/dev/null || true)
  case "$kq" in
    ""|*"runtime_unavailable"*|*"isn't running"*) so_tk="chưa đọc được (Orca chưa chạy)" ;;
    *) so_tk=$(printf '%s\n' "$kq" | grep -vcE '^No managed|^$|^ *system ' || true)
       so_tk="${so_tk} tài khoản đã thêm (Claude dùng token: xem dòng dưới)" ;;
  esac
  kq=$(chay_orca orca-ide bot list --json 2>/dev/null || true)
  case "$kq" in
    ""|*'"ok": false'*|*'"ok":false'*) so_bot="chưa đọc được (Orca chưa chạy, hoặc cần «orca-ide auth login»)" ;;
    *) so_bot=$(printf '%s' "$kq" | grep -c '"name"' || true) ;;
  esac

  dong() { local ten="$1"; while [ "${#ten}" -lt 30 ]; do ten="$ten "; done; printf '  %s │ %s\n' "$ten" "$2"; }
  printf '\n'
  dong "THỨ" "TRẠNG THÁI"
  dong "──────────────────────────────" "──────────────────────────────"
  dong "Dịch vụ Orca (orca-serve)" "$(if [ "$dv" = active ]; then echo "✔ đang chạy"; else echo "✘ $dv"; fi)"
  dong "Tailscale" "$(if [ -n "$ts" ]; then echo "✔ nối, IP $ts"; else echo "✘ chưa nối"; fi)"
  dong "Tài khoản AI" "$so_tk"
  dong "Token Claude" "$(if [ -s "$HOME_ORCA/.config/systemd/user/orca-serve.service.d/claude-token.conf" ]; then echo "✔ đã đặt (không in ra)"; else echo "— chưa đặt"; fi)"
  dong "Số bot" "$so_bot"
  dong "Linger (sống sau reboot)" "$(if [ -e "/var/lib/systemd/linger/${USER_ORCA}" ]; then echo "✔ bật"; else echo "✘ chưa bật"; fi)"
  printf '\n'
}

# ── Dán token Claude (--dat-token-claude) ───────────────────────────────────────────────────────
dat_token_claude() {
  [ "$(id -u)" -eq 0 ] || loi "Chạy bằng root nhé." "Gõ «sudo -i» rồi dán lại."
  id "$USER_ORCA" >/dev/null 2>&1 || loi "Chưa cài Orca (chưa có người dùng ${USER_ORCA})." "Dán dòng cài đầy đủ trước."
  local token="" thumuc="$HOME_ORCA/.config/systemd/user/orca-serve.service.d"
  [ -r /dev/tty ] || loi "Không có bàn phím để nhập token." "Mở Browser terminal của Hostinger rồi dán lại."
  printf '  Dán token Claude (gõ ẩn, không hiện chữ) rồi Enter: ' >/dev/tty
  read -rs token </dev/tty; printf '\n' >/dev/tty
  [ -n "$token" ] || loi "Bạn chưa dán token."
  [[ "$token" =~ ^[A-Za-z0-9._-]{20,}$ ]] || loi "Chuỗi vừa dán không giống token (có khoảng trắng hoặc quá ngắn)." \
      "Chạy lại trên máy tính: claude setup-token, copy ĐÚNG một dòng token, dán lại."
  install -d -m 700 -o "$USER_ORCA" -g "$USER_ORCA" "$HOME_ORCA/.config/systemd" "$HOME_ORCA/.config/systemd/user" "$thumuc"
  ( umask 077; printf '[Service]\nEnvironment=CLAUDE_CODE_OAUTH_TOKEN=%s\n' "$token" >"$thumuc/claude-token.conf" )
  chown "$USER_ORCA:$USER_ORCA" "$thumuc/claude-token.conf"; chmod 600 "$thumuc/claude-token.conf"
  token=""
  ok "Đã cất token vào tệp riêng (quyền 600, không in ra)"
  if [ "$KHONG_SYSTEMD" = "1" ]; then
    canh "Chế độ thử: không khởi động lại dịch vụ."
  else
    { chay_orca systemctl --user daemon-reload && chay_orca systemctl --user restart orca-serve; } \
      || loi "Đã lưu token nhưng không khởi động lại được dịch vụ." "Chạy: su - ${USER_ORCA} rồi: systemctl --user restart orca-serve"
    ok "Đã khởi động lại Orca để nhận token"
  fi
}

giup() {
  cat <<'EOT'
cai-orca.sh — dựng Orca server trên VPS.
  Cài đầy đủ:        curl -fsSL https://go.10xos.net/cai-orca | bash
  Bảng trạng thái:   ... | bash -s -- --kiem
  Mã ghép mới:       ... | bash -s -- --ma
  Dán token Claude:  ... | bash -s -- --dat-token-claude
EOT
}

# ── Chạy ────────────────────────────────────────────────────────────────────────────────────────
# Bọc trong main() để bash đọc hết tệp rồi mới chạy — cần khi chạy kiểu «curl | bash».
main() {
  exec </dev/null
  case "${1:-}" in
    -h|--help|--giup) giup; return 0 ;;
    --kiem)  bang_trang_thai; return 0 ;;
    --dat-token-claude) dat_token_claude; return 0 ;;
    --ma)
      [ "$(id -u)" -eq 0 ] || loi "Chạy bằng root nhé."
      IP_TS=$(ip_tailscale); [ -n "$IP_TS" ] || loi "Tailscale chưa nối." "Dán dòng cài đầy đủ."
      in_ma_ghep; in_viec_con_lai; return 0 ;;
    "") ;;
    *) loi "Không hiểu «$1»." "Xem: ... | bash -s -- --help" ;;
  esac

  noi "══ cai-orca · dựng Orca server cho bạn · $(date '+%d/%m/%Y %H:%M') ══"
  kiem_may
  cap_nhat_apt
  tao_user
  cai_node_va_ai
  cai_tailscale
  cai_orca_server
  dung_dich_vu
  in_ma_ghep
  buoc "Bước 9/9 · Xong phần máy chủ"
  ok "VPS đã sẵn sàng. Còn 3 thứ bạn cần làm (xem ở trên và ngay dưới đây)."
  in_viec_con_lai
  man_hinh ""
  return 0
}

main "$@"
exit 0
