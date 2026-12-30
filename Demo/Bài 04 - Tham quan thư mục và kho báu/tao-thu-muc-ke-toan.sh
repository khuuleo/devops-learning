#!/bin/bash
# Tạo "thư mục kế toán lộn xộn" cho LAB 3 của Bài 04 — chạy TRONG máy Ubuntu:
#     bash tao-thu-muc-ke-toan.sh
# Chỉ tạo file trong ~/ke-toan-lon-xon. File .xlsx/.pdf ở đây là file chữ giả lập (để thực hành).
# Làm lại từ đầu:  bash tao-thu-muc-ke-toan.sh --lam-lai

D="$HOME/ke-toan-lon-xon"
if [ -e "$D" ]; then
  if [ "$1" = "--lam-lai" ]; then rm -rf -- "$D"
  else echo "Đã có $D. Làm lại từ đầu:  bash tao-thu-muc-ke-toan.sh --lam-lai"; exit 0; fi
fi
mkdir -p "$D"
KH=("Cong ty ABC" "Cong ty Minh Long" "Cua hang Hoa Mai" "Cong ty ABC" "Nha sach Tri Thuc")
n=0
for t in T01 T02 T03; do
  echo "Bao cao thang $t: doanh thu 1.250.000.000 - chi phi 830.000.000" > "$D/baocao-$t.xlsx"
  echo "Bang luong $t: 12 nhan vien" > "$D/bang-luong-$t.xlsx"
  for k in 1 2 3; do
    kh="${KH[$((n % 5))]}"; n=$((n + 1))
    printf 'Hoa don %s-%s\nKhach hang: %s\nSo tien: %s.000 VND\n' "$t" "$k" "$kh" "$((n * 1250))" > "$D/hoa-don-$t-$k.pdf"
  done
done
for i in 1 2 3 4; do echo "file tam, xoa duoc" > "$D/file-tam-$i.tmp"; done
cp "$D/baocao-T02.xlsx" "$D/ban-sao-baocao-T02.xlsx"
echo "ghi chu: nho hoi chi Lan ve hoa don T03-2" > "$D/ghi-chu-linh-tinh.txt"
echo "✅ Đã tạo thư mục lộn xộn: $D ($(ls "$D" | wc -l) file). Xem bằng:  ls ~/ke-toan-lon-xon"
