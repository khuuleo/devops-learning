#!/bin/bash
# ============================================================
#  sinh-log.sh · Cửa hàng giả "Bánh mì Sang"  (Nhập môn 6)
#  Mở cửa hàng: mỗi 2 giây ghi 1 dòng nhật ký vào
#      ~/cua-hang/log/app.log
#  Đóng cửa hàng: bấm Ctrl+C
#  Script CHỈ làm việc trong thư mục ~/cua-hang, không xoá gì.
#  Cách chạy:   bash sinh-log.sh
# ============================================================

NHA="$HOME/cua-hang"
LOG="$NHA/log/app.log"
CONF="$NHA/cua-hang.conf"

mkdir -p "$NHA/log/cu"

# File cấu hình: học viên sửa bằng vi để tạo "sự cố"
if [ ! -f "$CONF" ]; then
  printf 'thanh_toan=bat\n' > "$CONF"
fi

# Nhật ký các ngày trước (chỉ tạo nếu chưa có)
if [ ! -f "$NHA/log/app-hom-qua.log" ]; then
cat > "$NHA/log/app-hom-qua.log" <<'LOG1'
2026-12-27 08:05:37 INFO GET /san-pham/banh-mi 200 khach=lan
2026-12-27 08:07:21 INFO GET /trang-chu 200 khach=tuan
2026-12-27 08:14:18 INFO POST /thanh-toan 200 don=DH1010 khach=lan
2026-12-27 08:20:55 WARN GET /san-pham/tra-sua 200 cham 5.4s khach=tuan
2026-12-27 08:23:08 INFO GET /san-pham/ca-phe 200 khach=an
2026-12-27 08:27:03 WARN GET /san-pham/banh-bao 200 cham 5.6s khach=tuan
2026-12-27 08:33:43 INFO POST /gio-hang 200 them ca-phe khach=hoa
2026-12-27 08:36:25 INFO GET /trang-chu 200 khach=minh
2026-12-27 08:40:07 INFO GET /trang-chu 200 khach=minh
2026-12-27 08:44:06 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-27 08:47:27 INFO GET /san-pham/banh-mi 200 khach=minh
2026-12-27 08:50:47 INFO GET /san-pham/banh-bao 200 khach=minh
2026-12-27 08:56:13 INFO POST /gio-hang 200 them tra-sua khach=tuan
2026-12-27 09:02:32 INFO GET /trang-chu 200 khach=tuan
2026-12-27 09:03:48 INFO POST /gio-hang 200 them banh-mi khach=hoa
2026-12-27 09:07:11 INFO GET /san-pham/tra-sua 200 khach=an
2026-12-27 09:12:59 INFO GET /san-pham/ca-phe 200 khach=lan
2026-12-27 09:15:36 INFO GET /trang-chu 200 khach=lan
2026-12-27 09:17:48 INFO GET /san-pham/banh-mi 200 khach=lan
2026-12-27 09:24:10 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-27 09:31:00 INFO POST /thanh-toan 200 don=DH1011 khach=minh
2026-12-27 09:34:11 INFO POST /thanh-toan 200 don=DH1012 khach=minh
2026-12-27 09:39:44 INFO GET /trang-chu 200 khach=lan
2026-12-27 09:43:41 INFO GET /san-pham/ca-phe 200 khach=an
2026-12-27 09:50:39 INFO GET /san-pham/banh-mi 200 khach=minh
2026-12-27 09:54:57 INFO GET /san-pham/banh-bao 200 khach=minh
2026-12-27 10:01:17 INFO POST /gio-hang 200 them banh-bao khach=lan
2026-12-27 10:07:51 INFO GET /san-pham/tra-sua 200 khach=an
2026-12-27 10:14:24 INFO POST /thanh-toan 200 don=DH1013 khach=minh
2026-12-27 10:14:51 WARN GET /san-pham/ca-phe 200 cham 3.4s khach=minh
2026-12-27 10:15:45 WARN GET /san-pham/tra-sua 200 cham 3.5s khach=hoa
2026-12-27 10:16:37 ERROR POST /thanh-toan 500 thanh toan that bai khach=lan
2026-12-27 10:17:14 WARN ngan-hang: Error ket noi, thu lai khach=tuan
2026-12-27 10:18:01 ERROR POST /thanh-toan 500 thanh toan that bai khach=lan
2026-12-27 10:18:29 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-27 10:19:22 ERROR POST /thanh-toan 500 thanh toan that bai khach=tuan
2026-12-27 10:19:56 INFO POST /thanh-toan 200 don=DH1014 khach=tuan
2026-12-27 10:20:51 ERROR POST /thanh-toan 500 thanh toan that bai khach=minh
2026-12-27 10:21:50 INFO POST /thanh-toan 200 don=DH1015 khach=minh
2026-12-27 10:22:44 ERROR POST /thanh-toan 500 thanh toan that bai khach=an
2026-12-27 10:23:38 ERROR POST /thanh-toan 500 thanh toan that bai khach=lan
2026-12-27 10:24:00 WARN ngan-hang: Error ket noi, thu lai khach=an
2026-12-27 10:24:27 ERROR POST /thanh-toan 500 thanh toan that bai khach=tuan
2026-12-27 10:25:21 WARN GET /san-pham/banh-bao 200 cham 6.4s khach=tuan
2026-12-27 10:25:56 ERROR POST /thanh-toan 500 thanh toan that bai khach=tuan
2026-12-27 10:26:46 ERROR POST /thanh-toan 500 thanh toan that bai khach=an
2026-12-27 10:27:07 WARN ngan-hang: Error ket noi, thu lai khach=hoa
2026-12-27 10:27:29 ERROR POST /thanh-toan 500 thanh toan that bai khach=minh
2026-12-27 10:28:09 ERROR POST /thanh-toan 500 thanh toan that bai khach=hoa
2026-12-27 10:29:06 ERROR POST /thanh-toan 500 thanh toan that bai khach=lan
2026-12-27 10:29:53 WARN ngan-hang: Error ket noi, thu lai khach=lan
2026-12-27 10:30:52 INFO POST /thanh-toan 200 don=DH1016 khach=minh
2026-12-27 10:31:46 INFO POST /thanh-toan 200 don=DH1017 khach=minh
2026-12-27 10:32:45 ERROR POST /thanh-toan 500 thanh toan that bai khach=an
2026-12-27 10:33:27 WARN ngan-hang: Error ket noi, thu lai khach=minh
2026-12-27 10:33:59 WARN GET /san-pham/ca-phe 200 cham 4.3s khach=minh
2026-12-27 10:34:27 ERROR POST /thanh-toan 500 thanh toan that bai khach=lan
2026-12-27 10:35:13 INFO GET /trang-chu 200 khach=an
2026-12-27 10:41:34 INFO GET /trang-chu 200 khach=lan
2026-12-27 10:48:23 INFO GET /trang-chu 200 khach=hoa
2026-12-27 10:53:41 INFO POST /thanh-toan 200 don=DH1018 khach=hoa
2026-12-27 10:58:47 INFO GET /trang-chu 200 khach=lan
2026-12-27 11:04:29 INFO GET /trang-chu 200 khach=an
2026-12-27 11:07:03 INFO GET /trang-chu 200 khach=lan
2026-12-27 11:09:23 INFO POST /gio-hang 200 them banh-mi khach=hoa
2026-12-27 11:11:31 INFO POST /thanh-toan 200 don=DH1019 khach=tuan
2026-12-27 11:15:18 INFO GET /san-pham/banh-bao 200 khach=tuan
2026-12-27 11:19:19 INFO POST /gio-hang 200 them ca-phe khach=tuan
2026-12-27 11:20:25 INFO GET /trang-chu 200 khach=lan
2026-12-27 11:25:17 INFO GET /san-pham/tra-sua 200 khach=hoa
2026-12-27 11:27:56 INFO GET /trang-chu 200 khach=an
2026-12-27 11:29:03 INFO POST /thanh-toan 200 don=DH1020 khach=hoa
2026-12-27 11:36:03 INFO GET /san-pham/ca-phe 200 khach=tuan
2026-12-27 11:39:57 WARN GET /san-pham/tra-sua 200 cham 4.6s khach=hoa
2026-12-27 11:42:05 INFO POST /thanh-toan 200 don=DH1021 khach=hoa
2026-12-27 11:44:37 INFO POST /thanh-toan 200 don=DH1022 khach=tuan
2026-12-27 11:46:13 INFO GET /san-pham/tra-sua 200 khach=hoa
2026-12-27 11:47:18 INFO GET /trang-chu 200 khach=hoa
2026-12-27 11:53:59 INFO GET /trang-chu 200 khach=hoa
2026-12-27 11:58:26 INFO GET /san-pham/ca-phe 200 khach=an
2026-12-27 12:02:45 INFO POST /gio-hang 200 them banh-bao khach=an
2026-12-27 12:09:44 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-27 12:10:55 INFO POST /thanh-toan 200 don=DH1023 khach=lan
2026-12-27 12:14:06 INFO GET /san-pham/banh-bao 200 khach=tuan
2026-12-27 12:16:46 INFO GET /trang-chu 200 khach=tuan
2026-12-27 12:19:54 INFO POST /gio-hang 200 them tra-sua khach=hoa
2026-12-27 12:25:14 INFO POST /gio-hang 200 them banh-mi khach=tuan
2026-12-27 12:31:44 INFO GET /san-pham/banh-mi 200 khach=lan
2026-12-27 12:34:05 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-27 12:39:18 INFO GET /san-pham/banh-mi 200 khach=an
2026-12-27 12:44:31 INFO GET /san-pham/tra-sua 200 khach=tuan
2026-12-27 12:50:37 INFO GET /san-pham/tra-sua 200 khach=hoa
2026-12-27 12:55:44 INFO POST /gio-hang 200 them tra-sua khach=hoa
2026-12-27 12:59:15 INFO POST /thanh-toan 200 don=DH1024 khach=lan
2026-12-27 13:05:14 INFO GET /san-pham/ca-phe 200 khach=lan
2026-12-27 13:12:04 WARN GET /san-pham/banh-mi 200 cham 6.0s khach=tuan
2026-12-27 13:18:01 INFO POST /thanh-toan 200 don=DH1025 khach=hoa
2026-12-27 13:20:55 INFO GET /trang-chu 200 khach=tuan
2026-12-27 13:23:59 WARN GET /san-pham/banh-mi 200 cham 6.2s khach=lan
2026-12-27 13:27:04 INFO GET /trang-chu 200 khach=an
2026-12-27 13:31:37 INFO GET /trang-chu 200 khach=tuan
2026-12-27 13:33:03 INFO GET /trang-chu 200 khach=hoa
2026-12-27 13:37:49 INFO GET /san-pham/banh-bao 200 khach=minh
2026-12-27 13:41:03 INFO GET /san-pham/banh-bao 200 khach=an
2026-12-27 13:46:34 INFO POST /thanh-toan 200 don=DH1026 khach=minh
2026-12-27 13:49:36 INFO GET /san-pham/banh-mi 200 khach=tuan
2026-12-27 13:53:14 INFO GET /trang-chu 200 khach=an
2026-12-27 13:59:26 INFO POST /gio-hang 200 them ca-phe khach=an
2026-12-27 14:02:28 INFO GET /san-pham/ca-phe 200 khach=minh
2026-12-27 14:09:02 INFO POST /gio-hang 200 them banh-mi khach=minh
LOG1
fi
if [ ! -f "$NHA/log/cu/app-2026-12-25.log" ]; then
cat > "$NHA/log/cu/app-2026-12-25.log" <<'LOG2'
2026-12-25 08:04:51 INFO GET /san-pham/banh-bao 200 khach=an
2026-12-25 08:10:51 INFO POST /thanh-toan 200 don=DH1001 khach=minh
2026-12-25 08:15:54 INFO GET /trang-chu 200 khach=an
2026-12-25 08:19:29 INFO GET /san-pham/banh-mi 200 khach=minh
2026-12-25 08:26:24 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-25 08:32:58 INFO POST /gio-hang 200 them ca-phe khach=an
2026-12-25 08:38:28 INFO GET /trang-chu 200 khach=lan
2026-12-25 08:41:31 INFO POST /thanh-toan 200 don=DH1002 khach=an
2026-12-25 08:45:18 INFO GET /san-pham/ca-phe 200 khach=tuan
2026-12-25 08:51:45 INFO GET /trang-chu 200 khach=hoa
2026-12-25 08:53:28 INFO GET /san-pham/tra-sua 200 khach=tuan
2026-12-25 08:59:10 INFO GET /san-pham/tra-sua 200 khach=lan
2026-12-25 09:02:07 INFO GET /trang-chu 200 khach=an
2026-12-25 09:07:55 INFO GET /trang-chu 200 khach=lan
2026-12-25 09:11:23 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-25 09:18:13 INFO GET /trang-chu 200 khach=lan
2026-12-25 09:19:39 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-25 09:24:02 INFO POST /gio-hang 200 them banh-mi khach=tuan
2026-12-25 09:26:43 INFO GET /trang-chu 200 khach=hoa
2026-12-25 09:30:33 INFO POST /thanh-toan 200 don=DH1003 khach=lan
2026-12-25 09:32:33 INFO POST /gio-hang 200 them ca-phe khach=minh
2026-12-25 09:33:38 INFO POST /thanh-toan 200 don=DH1004 khach=lan
2026-12-25 09:36:08 INFO GET /san-pham/ca-phe 200 khach=an
2026-12-25 09:38:45 INFO POST /gio-hang 200 them banh-bao khach=minh
2026-12-25 09:40:44 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-25 09:41:44 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-25 09:42:54 INFO GET /san-pham/ca-phe 200 khach=minh
2026-12-25 09:49:02 INFO GET /trang-chu 200 khach=an
LOG2
fi
if [ ! -f "$NHA/log/cu/app-2026-12-26.log" ]; then
cat > "$NHA/log/cu/app-2026-12-26.log" <<'LOG3'
2026-12-26 08:02:14 INFO GET /trang-chu 200 khach=minh
2026-12-26 08:08:26 INFO GET /san-pham/tra-sua 200 khach=hoa
2026-12-26 08:10:04 INFO POST /gio-hang 200 them ca-phe khach=lan
2026-12-26 08:13:08 INFO GET /san-pham/tra-sua 200 khach=lan
2026-12-26 08:18:00 INFO POST /thanh-toan 200 don=DH1005 khach=minh
2026-12-26 08:20:09 INFO POST /gio-hang 200 them ca-phe khach=tuan
2026-12-26 08:23:48 INFO POST /thanh-toan 200 don=DH1006 khach=minh
2026-12-26 08:26:09 INFO POST /gio-hang 200 them ca-phe khach=an
2026-12-26 08:30:27 INFO GET /san-pham/banh-mi 200 khach=tuan
2026-12-26 08:32:20 INFO GET /san-pham/banh-mi 200 khach=lan
2026-12-26 08:35:30 INFO GET /trang-chu 200 khach=minh
2026-12-26 08:41:35 INFO GET /san-pham/tra-sua 200 khach=tuan
2026-12-26 08:43:10 INFO GET /san-pham/ca-phe 200 khach=minh
2026-12-26 08:49:44 INFO GET /trang-chu 200 khach=an
2026-12-26 08:52:28 INFO GET /trang-chu 200 khach=lan
2026-12-26 08:57:16 INFO GET /trang-chu 200 khach=minh
2026-12-26 09:00:40 INFO GET /trang-chu 200 khach=hoa
2026-12-26 09:02:50 INFO POST /gio-hang 200 them tra-sua khach=tuan
2026-12-26 09:09:43 INFO POST /gio-hang 200 them ca-phe khach=an
2026-12-26 09:10:52 INFO POST /gio-hang 200 them tra-sua khach=tuan
2026-12-26 09:12:09 INFO GET /san-pham/banh-mi 200 khach=lan
2026-12-26 09:15:48 ERROR GET /anh/logo.png 404 khong tim thay file
2026-12-26 09:17:26 INFO POST /thanh-toan 200 don=DH1007 khach=tuan
2026-12-26 09:24:26 INFO GET /san-pham/tra-sua 200 khach=minh
2026-12-26 09:31:16 INFO POST /thanh-toan 200 don=DH1008 khach=tuan
2026-12-26 09:35:49 INFO POST /gio-hang 200 them banh-bao khach=lan
2026-12-26 09:42:08 INFO POST /gio-hang 200 them banh-bao khach=tuan
2026-12-26 09:48:19 INFO GET /trang-chu 200 khach=lan
2026-12-26 09:50:18 INFO POST /thanh-toan 200 don=DH1009 khach=hoa
2026-12-26 09:54:36 INFO GET /san-pham/banh-bao 200 khach=an
LOG3
fi

KHACH=(lan minh hoa tuan an)
MON=(banh-mi ca-phe tra-sua banh-bao)
DON=$(( 2000 + RANDOM % 900 ))
DEM=0

ghi() {
  echo "$(date '+%Y-%m-%d %H:%M:%S') $1" >> "$LOG"
  DEM=$(( DEM + 1 ))
}

dong_cua() {
  echo
  echo "🔒 Đã đóng cửa hàng. Hôm nay ghi $DEM dòng."
  echo "   Nhật ký vẫn còn ở: $LOG"
  exit 0
}
trap dong_cua INT

echo "🏪 Cửa hàng Bánh mì Sang đã mở cửa."
echo "   Nhật ký: $LOG"
echo "   Cấu hình: $CONF"
echo "   Bấm Ctrl+C để đóng cửa hàng."
echo
ghi "INFO cua hang mo cua"

while true; do
  k=${KHACH[$(( RANDOM % 5 ))]}
  m=${MON[$(( RANDOM % 4 ))]}
  tt=$(grep '^thanh_toan=' "$CONF" | cut -d= -f2)
  r=$(( RANDOM % 100 ))
  if [ $r -lt 25 ]; then
    ghi "INFO GET /trang-chu 200 khach=$k"
  elif [ $r -lt 40 ]; then
    ghi "INFO GET /san-pham/$m 200 khach=$k"
  elif [ $r -lt 52 ]; then
    ghi "INFO POST /gio-hang 200 them $m khach=$k"
  elif [ $r -lt 88 ]; then
    if [ "$tt" = "tat" ]; then
      ghi "ERROR POST /thanh-toan 500 thanh toan that bai khach=$k"
    else
      ghi "INFO POST /thanh-toan 200 don=DH$DON khach=$k"
      DON=$(( DON + 1 ))
    fi
  elif [ $r -lt 95 ]; then
    ghi "WARN GET /san-pham/$m 200 cham $(( RANDOM % 4 + 3 )).$(( RANDOM % 10 ))s khach=$k"
  else
    ghi "ERROR GET /anh/logo.png 404 khong tim thay file"
  fi
  printf '\r🟢 Đang bán hàng... đã ghi %d dòng (thanh_toan=%s)   ' "$DEM" "$tt"
  sleep 2
done
