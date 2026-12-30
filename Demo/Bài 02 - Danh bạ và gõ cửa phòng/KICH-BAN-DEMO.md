# Kịch bản demo · Bài 02 · Danh bạ và gõ cửa phòng

Hai demo ngắn, dùng lại **server demo của Bài 01** (không cần cài thêm gì):
`Demo/Bài 01 - HTTP và HTTPS/server.py`

| Demo | Slide | Học viên thấy | Thời gian |
|---|---|---|---|
| 1. Tra danh bạ và tên tự đặt `bai2.test` | trang 7 | DNS chỉ đổi **tên → số**; sổ tay riêng (hosts) được xem đầu tiên | 15 phút |
| 2. Tự gây ra 4 kết quả | trang 15 | Phân biệt **mở · refused · timeout · lỗi DNS** bằng từ khoá | 15 phút |

---

## Chuẩn bị (5 phút trước giờ học)

1. Máy người dạy và máy học viên **cùng một Wi-Fi**.
2. Trên máy người dạy, bật server Bài 01:
   ```bash
   cd ~/Desktop/devops_learning/"Demo/Bài 01 - HTTP và HTTPS"
   python3 server.py
   ```
   Ghi lại **IP LAN** mà server in ra (vd `192.168.1.15`). Gõ IP này vào ô “IP người dạy” trên slide 7 và 15: các lệnh trên slide tự điền IP.
3. Trên máy học viên, thử nhanh: mở `http://IP-NGUOI-DAY:8000`. Thấy trang demo là ổn.
4. macOS người dạy: nếu bật **Firewall → Stealth mode**, tắt tạm trong giờ học. Nếu không, demo “refused” sẽ thành “timeout” (máy im lặng thay vì từ chối).

---

## Demo 1 · Tra danh bạ và tên tự đặt (slide 7)

**Bước 1. Tra một tên có thật** (học viên gõ):
```bash
nslookup shopee.vn
```
👀 Chỉ vào dòng `Address:` → “đây là **số nhà** của shop mà danh bạ trả về”.

**Bước 2. Tra một tên gõ sai:**
```bash
nslookup khong-co-that.test
```
👀 Thấy `NXDOMAIN` hoặc `can't find` → “danh bạ **không có** tên này = lỗi DNS”.

**Bước 3. Ghi tên tự đặt vào sổ tay riêng (hosts) của máy học viên.**
Thêm đúng **một dòng** vào cuối file (thay IP người dạy):
```
192.168.1.15   bai2.test
```

| Máy học viên | Cách mở file hosts | Xoá trí nhớ DNS sau khi sửa |
|---|---|---|
| macOS | `sudo vi /etc/hosts` (nhập mật khẩu máy, `i` để gõ, `Esc` rồi `:wq` để lưu và thoát) | `sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder` |
| Linux | `sudo vi /etc/hosts` | thường không cần |

> Người dạy nên tự gõ phần này trên máy học viên: sửa file hệ thống cần quyền quản trị.

**Bước 4. Kiểm tra:**
```bash
ping bai2.test          # Ctrl+C để dừng
```
👀 Dòng đầu hiện đúng IP người dạy.

Mở trình duyệt: `http://bai2.test:8000` → trang demo của người dạy hiện ra.
Câu chốt: “Trên Internet **không có** tên bai2.test. Máy anh tìm thấy vì ta ghi vào **sổ tay riêng**, chỗ được xem **đầu tiên**.”

Nếu trình duyệt không mở được (một số trình duyệt bật “DNS bảo mật” riêng): dùng lệnh `curl http://bai2.test:8000`, lệnh này luôn đọc file hosts.

**Dọn dẹp (bắt buộc):** mở lại file hosts, **xoá dòng `bai2.test`**, lưu, rồi chạy lại lệnh xoá trí nhớ DNS.

---

## Demo 2 · Tự gây ra 4 kết quả (slide 15)

Học viên gõ lần lượt 4 lệnh. Sau mỗi lệnh, chỉ lên bảng “Hỏng ở chặng nào?” (slide 11).

| # | Lệnh | Kết quả mong đợi | Giải thích bằng hình ảnh giao hàng |
|---|---|---|---|
| ✅ | `curl http://IP:8000` | Ra một đoạn HTML của trang demo | Đúng nhà, đúng phòng, có người mở cửa |
| ❌ | `curl http://IP:9999` | `Failed to connect … Connection refused` (gần như **ngay lập tức**) | Đúng nhà, nhưng phòng 9999 trống |
| ⏳ | `curl http://10.255.255.1` | **Đứng chờ mãi**, không có chữ nào; chờ ~10 giây rồi bấm `Ctrl+C` | Gõ mãi không ai trả lời |
| 📒 | `curl http://khong-co-that.test` | `Could not resolve host` | Danh bạ không có tên này |

**Biến thể cho học viên thấy rõ hơn:**
- Người dạy **tắt server** (`Ctrl+C`) → học viên chạy lại lệnh ✅ → giờ thành ❌ `refused`. Câu hỏi: “Nhà vẫn còn, sao lại bị từ chối?” (vì chương trình trong phòng 8000 đã nghỉ). Bật lại server.
- Đo thời gian để thấy “từ chối ngay” và “chờ mãi” khác nhau: mac/Linux thêm `time` trước lệnh (`time curl http://IP:9999`).

**Nếu kết quả khác mong đợi:**
- Lệnh ⏳ báo `No route to host` hoặc `Network is unreachable` thay vì timeout: mạng đó trả lời “không có đường”. Vẫn dùng được để giải thích “không tới được nhà”; hoặc thử `http://192.0.2.1` (dải IP chỉ dùng làm ví dụ).
- Lệnh ❌ chờ lâu rồi timeout: firewall máy người dạy đang chặn im lặng (xem bước 4 phần Chuẩn bị).

---

## Sau giờ học
- Tắt server (`Ctrl+C`).
- Kiểm tra đã xoá dòng `bai2.test` trong file hosts của máy học viên.
- Bật lại Stealth mode trên máy người dạy nếu đã tắt.
