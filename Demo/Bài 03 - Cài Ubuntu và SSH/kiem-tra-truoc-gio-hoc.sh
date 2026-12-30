#!/bin/bash
# Kiểm tra máy người dạy trước buổi Bài 03 (Tuần 05) — chạy trên macOS:
#     bash kiem-tra-truoc-gio-hoc.sh
# Chỉ KIỂM TRA và in hướng dẫn, không thay đổi gì trên máy.
# Dọn máy ảo demo sau buổi học:  bash kiem-tra-truoc-gio-hoc.sh --don-dep

VM="demo-lop"
G=$'\033[32m'; R=$'\033[31m'; Y=$'\033[33m'; C=$'\033[36m'; B=$'\033[1m'; X=$'\033[0m'
ok(){ echo "  ${G}✅${X} $1"; }
no(){ echo "  ${R}❌${X} $1"; echo "     ${Y}→ $2${X}"; }

if [ "$1" = "--don-dep" ]; then
  echo "${B}Xoá máy ảo '$VM' (chỉ máy ảo demo, không đụng dữ liệu khác)?${X} Gõ yes để đồng ý:"
  read -r ans
  if [ "$ans" = "yes" ]; then multipass delete "$VM" && multipass purge && echo "${G}Đã xoá $VM.${X}"; else echo "Huỷ."; fi
  echo "Nhớ tắt Đăng nhập từ xa: Cài đặt hệ thống › Cài đặt chung › Chia sẻ › Đăng nhập từ xa."
  exit 0
fi

echo
echo "${B}${C}🔎 Kiểm tra máy người dạy cho Bài 03${X}"
echo

# 1. Multipass
if command -v multipass >/dev/null 2>&1; then
  ok "Đã cài Multipass ($(multipass version 2>/dev/null | head -1))"
  if multipass list 2>/dev/null | grep -q "^$VM "; then
    ok "Máy ảo '$VM' đã có sẵn (đã tải bản Ubuntu → demo sẽ nhanh)"
  else
    echo "  ${Y}ℹ️${X}  Chưa có máy ảo '$VM'. Nên chạy thử 1 lần trước giờ học để tải sẵn Ubuntu:"
    echo "     ${C}multipass launch 24.04 --name thu-truoc && multipass delete thu-truoc && multipass purge${X}"
  fi
else
  no "Chưa cài Multipass" "brew install --cask multipass   (hoặc tải bộ cài ở multipass.run)"
fi

# 2. IP trong mạng Wi-Fi
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)
if [ -n "$IP" ]; then ok "IP của máy trong mạng: ${B}$IP${X}"; else no "Không tìm thấy IP" "Kiểm tra máy đã kết nối Wi-Fi/mạng chưa"; fi

# 3. Đăng nhập từ xa (SSH, port 22)
if nc -z -G 2 127.0.0.1 22 >/dev/null 2>&1; then
  ok "SSH (port 22) đang mở: Đăng nhập từ xa đã bật"
else
  no "SSH (port 22) chưa mở" "Cài đặt hệ thống › Cài đặt chung › Chia sẻ › bật 'Đăng nhập từ xa', chọn 'Chỉ những người dùng này: hocvien'"
fi

# 4. Tài khoản khách cho học viên
if id hocvien >/dev/null 2>&1; then
  ok "Đã có tài khoản 'hocvien'"
  if id -Gn hocvien | tr ' ' '\n' | grep -qx admin; then
    no "'hocvien' đang là quản trị viên (admin)" "Đổi thành người dùng Tiêu chuẩn để an toàn: Cài đặt hệ thống › Người dùng & Nhóm"
  else
    ok "'hocvien' là người dùng tiêu chuẩn (không có quyền admin)"
  fi
else
  no "Chưa có tài khoản 'hocvien'" "Cài đặt hệ thống › Người dùng & Nhóm › Thêm người dùng: loại Tiêu chuẩn, tên 'hocvien', mật khẩu tạm thời"
fi

echo
echo "${B}📋 Đưa cho học viên:${X}  ${C}ssh hocvien@${IP:-IP-MAY-BAN}${X}"
echo "${B}👀 Trong lúc demo, xem ai đang đăng nhập:${X}  ${C}who${X}"
echo "${B}🧹 Sau buổi học:${X}  ${C}bash kiem-tra-truoc-gio-hoc.sh --don-dep${X}  và tắt Đăng nhập từ xa"
echo
