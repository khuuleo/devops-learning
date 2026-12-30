# Kịch bản · Kiểm tra cuối tháng 01 · Ca trực giả lập (Phần C)

Dùng với `08 - Kiểm tra cuối tháng 01.html`, slide Ticket #1 → #5. Mỗi ticket khoảng 8 phút.

**Nguyên tắc:** người dạy làm phần **Chuẩn bị** khi học viên quay mặt đi, rồi mới mở slide ticket. Học viên tự đi checklist 5 bước, ghi phiếu ra giấy. Người dạy **không nhắc**. Tích **Đạt** khi học viên chỉ đúng **chặng hỏng** (không bắt buộc sửa được). Sau mỗi ticket làm phần **Hoàn tác** trước khi sang ticket tiếp.

## Chuẩn bị chung (trước giờ học)
1. Máy người dạy và máy học viên cùng Wi-Fi.
2. Trên máy người dạy, bật server demo Bài 01:
   ```bash
   cd "$HOME/Desktop/devops_learning/Demo/Bài 01 - HTTP và HTTPS"
   python3 server.py
   ```
   Ghi lại IP LAN server in ra (vd `192.168.1.15`), gõ vào ô “IP người dạy” trên slide ticket.
3. Trên máy học viên, file hosts có dòng `IP-NGUOI-DAY   bai2.test` (đã làm ở Demo Bài 02). Nếu chưa có thì thêm (xem `Demo/Bài 02 - Danh bạ và gõ cửa phòng/KICH-BAN-DEMO.md`).
4. Học viên thử nhanh: mở `http://IP:8000` và `http://bai2.test:8000` đều ra trang demo.
5. Tìm một IP **không có máy nào dùng** trong mạng, cùng dải với máy học viên, vd `192.168.1.250` (thử `ping 192.168.1.250` không ai trả lời là được). Dùng cho Ticket 3.

---

## Ticket 1 · Chương trình web đã tắt
- **Chuẩn bị:** bấm `Ctrl+C` ở cửa sổ đang chạy `server.py`.
- **Học viên sẽ thấy:** `ping IP` có trả lời; `curl http://IP:8000` → `Connection refused` ngay.
- **Đáp án:** ④ cửa phòng: phòng 8000 trống, chương trình đã tắt.
- **Hoàn tác:** chạy lại `python3 server.py`.

## Ticket 2 · Link sai số phòng
- **Chuẩn bị:** không cần làm gì. Ticket gửi link `:8080`, ghi chú nói web chạy cổng 8000.
- **Học viên sẽ thấy:** `curl http://IP:8080` → refused; `curl http://IP:8000` → ra trang.
- **Đáp án:** ④ cửa phòng: link ghi sai số phòng.
- **Hoàn tác:** không cần.

## Ticket 3 · Sổ tay riêng ghi sai số nhà
- **Chuẩn bị:** trên **máy học viên**, sửa dòng `bai2.test` trong file hosts thành IP không ai dùng:
  ```
  192.168.1.250   bai2.test
  ```
  | Máy học viên | Mở file hosts | Xoá trí nhớ DNS |
  |---|---|---|
  | macOS | `sudo vi /etc/hosts` | `sudo dscacheutil -flushcache; sudo killall -HUP mDNSResponder` |
- **Học viên sẽ thấy:** `ping bai2.test` hiện IP `192.168.1.250` (không phải IP người dạy) và không ai trả lời; mở bằng IP đúng thì được. `nslookup bai2.test` báo không có, vì nslookup hỏi tổng đài, **không** đọc file hosts: đây là điểm hay để giảng lại.
- **Đáp án:** ② danh bạ: sổ tay riêng ghi sai số nhà.
- **Hoàn tác:** sửa lại thành IP người dạy, xoá trí nhớ DNS.

## Ticket 4 · Bảo vệ chặn (firewall)
- **Chuẩn bị:** trên **máy người dạy** (Mac), server vẫn chạy, bật chặn mọi kết nối vào và chế độ im lặng:
  ```bash
  sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
  sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setblockall on
  sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
  ```
  (Hoặc: System Settings → Network → Firewall → bật, Options → **Block all incoming connections** + **Enable stealth mode**.)
- **Học viên sẽ thấy:** `ping IP` không trả lời; `curl http://IP:8000` → **đứng chờ mãi** (phải `Ctrl+C`), không phải refused.
- **Đáp án:** ③–④ bảo vệ chặn: máy chủ bật, chương trình chạy, nhưng mọi gói tin bị chặn im lặng.
- **Hoàn tác:**
  ```bash
  sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setblockall off
  sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode off
  ```
  Thử lại từ máy học viên: `curl http://IP:8000` phải ra trang. Nếu trước buổi học firewall đang tắt thì tắt lại bằng `--setglobalstate off`.

## Ticket 5 · Máy mình mất mạng
- **Chuẩn bị:** trên **máy học viên**, tắt Wi-Fi (bấm biểu tượng Wi-Fi → tắt). Mac có thể dùng lệnh `networksetup -setairportpower en0 off`.
- **Học viên sẽ thấy:** `ifconfig` không còn dòng `inet 192.168…`; `ping google.com` báo không phân giải được tên / không gửi được.
- **Đáp án:** ① máy mình: Wi-Fi đang tắt.
- **Hoàn tác:** bật lại Wi-Fi (`networksetup -setairportpower en0 on`), kiểm tra có IP.

---

## Sau buổi kiểm tra
- Tắt server (`Ctrl+C`).
- Kiểm tra firewall máy người dạy đã về như cũ.
- Máy học viên: file hosts có thể giữ dòng `bai2.test` đúng IP, hoặc xoá đi nếu không dùng nữa.
- Mở slide **Phiếu kết quả**, chụp màn hình gửi học viên.
