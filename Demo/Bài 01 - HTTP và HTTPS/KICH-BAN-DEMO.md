# 🎬 Demo Bài 1: HTTP vs HTTPS (thí nghiệm nghe lén)

*Series DevOps từ con số 0 · ~15 phút · Máy người dạy = **máy server**, máy học viên = **client***

```
  💻 Máy học viên  ── Wi-Fi ──►  🖥️ Máy của bạn (server.py)
     trình duyệt                    port 8000 = HTTP   🔓
                                    port 8443 = HTTPS  🔒
```

## 1. Chuẩn bị (5 phút trước giờ học)

1. Máy bạn và máy học viên **cùng một mạng Wi-Fi**.
2. Trên máy bạn:
   ```bash
   cd "$HOME/Desktop/devops_learning/Demo/Bài 01 - HTTP và HTTPS"
   python3 server.py
   ```
3. Terminal in ra **2 địa chỉ** cho học viên, ví dụ:
   ```
   🔓 HTTP :  http://192.168.1.15:8000
   🔒 HTTPS:  https://192.168.1.15:8443
   ```
4. macOS hỏi *“Cho phép Python nhận kết nối đến?”* → bấm **Cho phép**. *(Đây chính là firewall của máy, có thể nhắc nhẹ cho học viên.)*
5. Thử trước bằng điện thoại của bạn (cùng Wi-Fi) xem mở được không.

> ❗ **Học viên không vào được?** Kiểm tra: cùng Wi-Fi chưa, gõ đúng IP và port chưa, firewall đã cho phép chưa (*Cài đặt hệ thống → Mạng → Tường lửa*). Wi-Fi công ty/quán cà phê đôi khi **chặn các máy nói chuyện với nhau**; khi đó hãy bật hotspot điện thoại cho cả hai máy dùng chung.

Trong lúc demo, **chiếu terminal của bạn** cho học viên xem: mỗi lần họ bấm nút, một dòng mới hiện ra với **IP máy họ**, phương thức, đường dẫn và kết quả.

---

## 2. Phần 1: Học viên mở thử trang (3 phút)

Học viên mở **http://IP-máy-bạn:8000** trên trình duyệt. Chiếu terminal của bạn: mỗi lần họ tải trang, một dòng mới hiện ra kèm **IP máy họ**.

💬 “Máy anh vừa gửi một **thư hỏi** (request) tới máy tôi, máy tôi gửi lại **thư trả lời** (response). Đó là HTTP.”

> Trang demo còn có các nút GET / POST / PUT / DELETE. Bài 01 **không dạy** phần này (để học sau), bỏ qua.

---

## 3. Phần 2: HTTP vs HTTPS, thí nghiệm nghe lén (10 phút)

### Bước A: nhìn bằng mắt thường
- Học viên mở **http://IP:8000** → thanh địa chỉ ghi **“Không an toàn”**, trang có khung đỏ 🔓.
- Mở **https://IP:8443** → trình duyệt cảnh báo *“Kết nối không riêng tư”* → bấm **Nâng cao → Tiếp tục** *(Safari: Hiện chi tiết → truy cập trang web)* → khung xanh 🔒.

💬 “Cảnh báo này là vì chứng chỉ do chính mình tự ký, giống con dấu tự khắc. Trang thật (ngân hàng, Shopee) có chứng chỉ được tổ chức uy tín bảo lãnh nên không bị cảnh báo. Ta sẽ học kỹ ở bài Nginx & HTTPS.”

### Bước B: bật “máy nghe lén” trên máy bạn
Mở thêm một terminal trên **máy server** (cần mật khẩu máy):

```bash
sudo tcpdump -i en0 -A -s0 'tcp port 8000 or tcp port 8443' | grep -a --line-buffered mat_khau
```

> `en0` thường là Wi-Fi của Mac. Không thấy gì thì kiểm tra bằng `ifconfig`, hoặc dùng **Wireshark** (filter `tcp.port == 8000`) cho trực quan hơn. Bỏ đoạn `| grep …` để thấy toàn bộ gói tin.

### Bước C: so sánh
1. Học viên ở trang **HTTP**, kéo xuống phần *Thí nghiệm nghe lén*, gõ mật khẩu **giả** (vd `matkhau123`), bấm **Đăng nhập**.
   → Cửa sổ tcpdump hiện rõ: `{"ten":"ketoan01","mat_khau":"matkhau123"}` 😱
2. Học viên làm y hệt ở trang **HTTPS**.
   → Cửa sổ tcpdump **không hiện gì** (bỏ `grep` thì chỉ thấy ký tự loằng ngoằng).
3. Chỉ sang terminal server.py: **cả hai lần** server đều đọc được mật khẩu.

💬 **Câu chốt:**
> “HTTP như gửi chứng từ trong **phong bì hở**: ai cầm được trên đường đi cũng đọc được. HTTPS là **phong bì niêm phong**: chỉ người nhận có chìa khoá mới mở được. Người ở giữa (Wi-Fi quán cà phê, kẻ gian trong mạng) chỉ biết phong bì đi từ máy nào tới máy nào. Vì vậy **không bao giờ đăng nhập ở trang http://**.”

⚠️ Nhắc học viên: chỉ gõ **mật khẩu giả** trong thí nghiệm này.

---

## 4. Câu hỏi kiểm tra nhanh (sau demo)

1. Vì sao máy nghe lén thấy mật khẩu ở trang http mà không thấy ở trang https? → *https mã hoá dữ liệu trước khi gửi đi.*
2. Server có đọc được mật khẩu gửi qua https không? → *Có, server giữ chìa khoá. https chỉ chống người ở giữa.*
3. Ra quán cà phê, gặp trang đăng nhập ghi “Không an toàn” thì làm gì? → *Không đăng nhập.*

## 5. Kết thúc
- `Ctrl+C` ở các terminal.
- Dữ liệu ghi chú chỉ nằm trong RAM: tắt server là mất.
- File `cert.pem`, `key.pem`, `cert-ip.txt` là chứng chỉ tự tạo, xoá cũng được (lần sau tự tạo lại; tự tạo lại khi IP máy đổi).
