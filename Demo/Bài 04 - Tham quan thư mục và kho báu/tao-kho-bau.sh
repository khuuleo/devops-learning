#!/bin/bash
# Tạo trò chơi "Truy tìm kho báu" cho Bài 04 (Tuần 06) — chạy TRONG máy Ubuntu:
#     bash tao-kho-bau.sh
# Chỉ tạo file trong ~/kho-bau và /tmp/ket-sat-<tên-bạn>. Không đụng tới file nào khác.
# Chơi lại từ đầu:  bash tao-kho-bau.sh --lam-lai

GOC="$HOME/kho-bau"
KET="/tmp/ket-sat-$USER"

if [ -e "$GOC" ] || [ -e "$KET" ]; then
  if [ "$1" = "--lam-lai" ]; then
    rm -rf -- "$GOC" "$KET"
  else
    echo "Kho báu đã có sẵn ở $GOC. Bắt đầu bằng:  cat ~/kho-bau/bat-dau.txt"
    echo "Muốn tạo lại từ đầu:  bash tao-kho-bau.sh --lam-lai"
    exit 0
  fi
fi

MA="$(printf '%04d' $((RANDOM % 10000)))"
mkdir -p "$GOC/toa-nha/tang-1/kho" "$GOC/toa-nha/tang-1/le-tan" \
         "$GOC/toa-nha/tang-2/phong-ke-toan" "$GOC/toa-nha/tang-2/phong-nhan-su" \
         "$GOC/toa-nha/tang-3/phong-giam-doc" "$KET"

cat > "$GOC/bat-dau.txt" <<TXT
🗺️  TRUY TÌM KÉT SẮT CỦA CÔNG TY

Manh mối 1: két sắt được giấu rất kỹ. Hãy đi vào thư mục
    toa-nha/tang-2/phong-ke-toan
(đường dẫn TƯƠNG ĐỐI, tính từ thư mục kho-bau) rồi đọc file thu-1.txt

Gợi ý: cd ~/kho-bau  →  cd toa-nha/tang-2/phong-ke-toan  →  cat thu-1.txt
TXT

cat > "$GOC/toa-nha/tang-2/phong-ke-toan/thu-1.txt" <<TXT
✉️  Thư số 1 (phòng kế toán)

Manh mối 2 nằm ở phòng BÊN CẠNH: phong-nhan-su (cùng tầng 2).
Nhưng cẩn thận: đó là một FILE ẨN, ls bình thường sẽ không thấy.

Gợi ý: cd ../phong-nhan-su   rồi   ls -a
TXT

cat > "$GOC/toa-nha/tang-2/phong-nhan-su/.thu-2.txt" <<TXT
✉️  Thư số 2 (file ẩn, phòng nhân sự). Giỏi lắm!

Manh mối 3: đi xuống TẦNG 1, vào phòng kho. Ở đó có file so-kho.txt rất dài.
Chỉ DÒNG CUỐI CÙNG là manh mối, đừng đọc cả file!

Gợi ý: cd ../../tang-1/kho   rồi   tail -n 1 so-kho.txt
Thử thêm: wc -l so-kho.txt  (sổ kho có bao nhiêu dòng?)
TXT

for i in $(seq 1 199); do
  echo "Dòng $i: nhập kho $((i * 3)) thùng giấy A4 - kiểm kê bình thường"
done > "$GOC/toa-nha/tang-1/kho/so-kho.txt"
echo "Dòng 200: MANH MỐI 4 → két sắt ở thư mục tạm chung của cả hệ thống: $KET  (đường dẫn TUYỆT ĐỐI, bắt đầu bằng /). Trong đó có 20 phiếu, chỉ 1 phiếu có chữ KET SAT. Gợi ý: cd $KET  rồi  grep \"KET SAT\" *" >> "$GOC/toa-nha/tang-1/kho/so-kho.txt"

for i in $(seq -w 1 20); do
  echo "Phiếu $i: chứng từ thường, không có gì đặc biệt." > "$KET/phieu-$i.txt"
done
SO=$(printf '%02d' $(( (RANDOM % 20) + 1 )))
echo "Phiếu $SO: 🎉 KET SAT mở được bằng mật mã $MA — báo mật mã này cho người dạy!" > "$KET/phieu-$SO.txt"

echo "Phòng giám đốc chỉ có cái ghế. Kho báu không ở đây đâu 😄" > "$GOC/toa-nha/tang-3/phong-giam-doc/ghe.txt"
echo "Lễ tân: chào bạn! Manh mối không ở đây." > "$GOC/toa-nha/tang-1/le-tan/loi-chao.txt"

echo "✅ Đã giấu kho báu! Bắt đầu chơi bằng lệnh:"
echo "    cat ~/kho-bau/bat-dau.txt"
