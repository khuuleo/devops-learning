#!/usr/bin/env bash
# Bài 05 · Tạo "công ty nhỏ" trong máy ảo học tập: 3 nhân viên, 1 phòng ban, 2 file mẫu.
# CHỈ chạy trong máy ảo học tập (Multipass / WSL), KHÔNG chạy trên máy công ty hay server thật.
#   sudo bash tao-cong-ty.sh            → tạo
#   sudo bash tao-cong-ty.sh --don-dep  → xoá sạch những gì script đã tạo
set -e
MATKHAU="hoc123"                       # mật khẩu giả, chỉ dùng trong máy ảo học tập
NHANVIEN=(lan hung minh)
THUMUC=/srv/congty

if [ "$(id -u)" -ne 0 ]; then
  echo "❌ Cần chạy bằng sudo:  sudo bash $0"; exit 1
fi

if [ "$1" = "--don-dep" ]; then
  read -r -p "Xoá user lan, hung, minh, nhóm ketoan và $THUMUC? (gõ co để đồng ý) " ok
  [ "$ok" = "co" ] || { echo "Đã huỷ."; exit 0; }
  for u in "${NHANVIEN[@]}"; do id "$u" >/dev/null 2>&1 && deluser --remove-home "$u" >/dev/null 2>&1 && echo "🗑️  Đã xoá user $u"; done
  getent group ketoan >/dev/null && delgroup ketoan >/dev/null && echo "🗑️  Đã xoá nhóm ketoan"
  rm -rf "$THUMUC" && echo "🗑️  Đã xoá $THUMUC"
  echo "✅ Dọn xong."; exit 0
fi

getent group ketoan >/dev/null || addgroup ketoan >/dev/null
for u in "${NHANVIEN[@]}"; do
  if ! id "$u" >/dev/null 2>&1; then
    adduser --disabled-password --gecos "" "$u" >/dev/null
    echo "$u:$MATKHAU" | chpasswd
  fi
done
usermod -aG ketoan lan
usermod -aG ketoan hung
usermod -aG sudo lan                    # chỉ chị Lan được "xin chữ ký giám đốc"

mkdir -p "$THUMUC"
chmod 755 "$THUMUC"
printf 'BANG LUONG THANG 12\nLan     15.000.000\nHung    12.000.000\nMinh    10.000.000\n' > "$THUMUC/bang-luong.xlsx"
printf 'QUY CHE CONG TY\n1. Di lam dung gio\n2. Khong chia se mat khau\n' > "$THUMUC/quy-che.txt"
chown lan:ketoan "$THUMUC/bang-luong.xlsx" "$THUMUC/quy-che.txt"
chmod 644 "$THUMUC/bang-luong.xlsx" "$THUMUC/quy-che.txt"   # cố tình để LỘ bảng lương, Demo C sẽ sửa

echo "✅ Đã tạo công ty nhỏ:"
echo "   👩 lan  (nhóm ketoan, được dùng sudo)"
echo "   👨 hung (nhóm ketoan)"
echo "   🧑 minh (phòng khác)"
echo "   Mật khẩu cả 3 người: $MATKHAU   (chỉ dùng trong máy ảo học tập)"
echo
ls -l "$THUMUC"
echo
echo "Đổi sang một người:  su - hung    (gõ mật khẩu $MATKHAU, gõ exit để quay về)"
