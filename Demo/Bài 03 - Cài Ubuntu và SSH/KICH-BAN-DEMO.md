# 🎬 Demo Tuần 05 · Bài 03: Cài Ubuntu và SSH

*Series DevOps từ con số 0 · 3 demo ngắn cho 3 buổi B13–B15 · máy người dạy: macOS*

| Buổi | Demo | Chứng minh điều gì | Thời lượng |
|---|---|---|---|
| B13 | **Cài Ubuntu ngay trước lớp** bằng Multipass | Cài Linux = 5 bước; có thể tự động hoá bằng 1 lệnh | 10 phút |
| B14 | **Chuột vs lệnh**: tạo 12 thư mục tháng | Vì sao DevOps dùng dòng lệnh | 5 phút |
| B15 | **Cả lớp SSH vào máy người dạy** | Lệnh gõ ở máy mình nhưng chạy ở máy khác | 15 phút |

```
  💻 Máy học viên ── Wi-Fi ── ssh (port 22) ──►  🖥️ Máy người dạy (macOS)
                                                    └─ 🟠 máy ảo Ubuntu "demo-lop" (Multipass)
```

---

## 0. Chuẩn bị (làm trước giờ học, ~20 phút)

1. **Cài Multipass**: `brew install --cask multipass` (hoặc tải bộ cài ở multipass.run).
2. **Tải sẵn Ubuntu** (lần đầu phải tải vài trăm MB, đừng để tới giờ học mới tải):
   ```bash
   multipass launch 24.04 --name thu-truoc && multipass delete thu-truoc && multipass purge
   ```
3. **Tạo tài khoản khách** cho học viên: *Cài đặt hệ thống › Người dùng & Nhóm › Thêm người dùng*. Loại **Tiêu chuẩn** (không phải Quản trị viên), tên `hocvien`, mật khẩu tạm (vd `HocLinux2026`).
4. **Bật Đăng nhập từ xa (SSH)**: *Cài đặt hệ thống › Cài đặt chung › Chia sẻ › Đăng nhập từ xa* → bật, chọn **Chỉ những người dùng này: hocvien**.
5. Chạy script kiểm tra trong thư mục này:
   ```bash
   bash kiem-tra-truoc-gio-hoc.sh
   ```
   Mọi dòng phải là ✅. Script in sẵn lệnh `ssh hocvien@<IP>` để đưa cho học viên.
6. Thử SSH từ điện thoại/máy khác cùng Wi-Fi (hoặc `ssh hocvien@localhost` ngay trên máy) để chắc chắn đăng nhập được.

> ⚠️ An toàn: chỉ bật Đăng nhập từ xa trong giờ học, tài khoản `hocvien` không có quyền admin, mật khẩu tạm. Học xong thì tắt (mục 4).

---

## 1. Demo B13: Cài Ubuntu ngay trước lớp (10 phút)

Chiếu slide **“Cài một máy Linux gồm những bước nào?”** bên cạnh terminal.

```bash
multipass launch 24.04 --name demo-lop --cpus 2 --memory 2G --disk 10G
```
💬 “Lệnh này làm đủ 5 bước trên slide: lấy bản cài, tạo máy ảo 2 CPU / 2 GB RAM / 10 GB ổ đĩa, cài, tạo user, khởi động.” Trong lúc chờ (~1–2 phút), hỏi học viên: *“Theo bạn bây giờ đang ở bước nào?”*

```bash
multipass list                 # máy ảo đang chạy, có cả IP riêng của nó
multipass shell demo-lop       # “bước vào” máy ảo
```
👀 Chỉ vào dấu nhắc: đổi từ `➜  ~` (Oh My Zsh trên Mac) sang **`ubuntu@demo-lop:~$`** → “Chúng ta đang ở trong Linux.”

```bash
cat /etc/os-release            # đây là Ubuntu bản nào
whoami ; hostname ; pwd        # tôi là ai · máy nào · đang ở đâu (đúng 3 phần của dấu nhắc!)
free -h ; df -h /              # đúng 2 GB RAM, ~10 GB ổ đĩa như đã cấp
exit                           # quay về máy Mac, máy ảo vẫn chạy
```
💬 Chốt: “Máy ảo **mượn** tài nguyên máy thật. Hỏng thì xoá đi tạo lại trong 2 phút, như phòng dựng bằng vách ngăn.”

*(Tuỳ chọn, nếu có thêm 15 phút: cài bằng **UTM** + file ISO Ubuntu để học viên thấy các màn hình cài đặt có giao diện: chọn ngôn ngữ, ổ đĩa, tạo user.)*

---

## 2. Demo B14: Chuột vs lệnh (5 phút)

1. Mở Finder, tạo bằng chuột 12 thư mục `thang-01` … `thang-12`. Nhờ học viên bấm giờ.
2. Trong máy ảo:
   ```bash
   multipass shell demo-lop
   time mkdir thang-{01..12}
   ls
   ```
👀 12 thư mục xuất hiện trong chưa tới một giây.
💬 “Tưởng tượng phải làm việc này trên 50 server: đó là lý do DevOps làm việc bằng lệnh.”
*(Cú pháp `{01..12}` chỉ để demo, chưa cần học.)*

---

## 3. Demo B15: Cả lớp SSH vào máy người dạy (15 phút)

1. Chiếu terminal của bạn, gõ:
   ```bash
   who
   ```
   Lúc này chỉ có bạn.
2. Học viên (từ terminal trên máy họ, **không phải** trong máy ảo):
   ```bash
   ssh hocvien@<IP-máy-bạn>
   ```
   - Câu hỏi *“Are you sure you want to continue connecting (yes/no)?”* → gõ đủ chữ **`yes`**.
   - Gõ mật khẩu: **màn hình không hiện gì**, kể cả dấu `*`: đó là bình thường.
3. Bạn gõ lại `who` → mỗi học viên là **một dòng mới**, kèm IP máy họ. 🎉
4. Học viên gõ thử:
   ```bash
   whoami
   hostname        # ra tên máy của NGƯỜI DẠY
   pwd
   ```
   💬 “Bạn gõ trên bàn phím của mình, nhưng lệnh chạy trên máy của tôi.”
5. Cho cố tình sai: gõ sai mật khẩu → `Permission denied, please try again.` (đọc lỗi!).
6. Nối với Bài 02: học viên thử `ssh -p 2222 hocvien@<IP>` → **Connection refused** (không ai nghe port 2222).
7. Học viên gõ `exit` → bạn gõ `who` → dòng đó biến mất.

ℹ️ Máy người dạy là macOS (cùng gốc Unix với Linux), dấu nhắc trông hơi khác (`%` thay vì `$`), nhưng các lệnh cơ bản giống nhau.

---

## 4. Câu hỏi kiểm tra nhanh

1. Multipass vừa làm những bước nào khi cài Ubuntu? → *Lấy bản cài, tạo máy ảo, cài, tạo user, khởi động.*
2. Nhìn `ubuntu@demo-lop:~$`, bạn biết những gì? → *User ubuntu, máy demo-lop, đang ở thư mục nhà, là user thường.*
3. Khi SSH vào máy người dạy rồi gõ `hostname`, ra tên máy nào? Vì sao? → *Máy người dạy, vì lệnh chạy ở đó.*
4. Gõ mật khẩu SSH không thấy chữ, có phải bị lỗi không? → *Không, đó là cách bảo mật.*
5. `ssh -p 2222` báo refused nghĩa là gì? → *Tới được máy nhưng không có chương trình nào nghe port 2222.*

## 5. Dọn dẹp sau buổi học

```bash
bash kiem-tra-truoc-gio-hoc.sh --don-dep     # xoá máy ảo demo-lop (hỏi lại trước khi xoá)
```
Rồi **tắt Đăng nhập từ xa** (Cài đặt hệ thống › Chia sẻ). Có thể giữ tài khoản `hocvien` cho Bài 04–05 (tham quan thư mục, phân quyền).
