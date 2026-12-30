# 🎬 Demo Tuần 06 · Bài 04: Tham quan thư mục và kho báu

*Series DevOps từ con số 0 · 3 demo cho 3 buổi B16–B18 · chạy trong máy ảo Ubuntu của người dạy*

| Buổi | Demo | Chứng minh điều gì | Thời lượng |
|---|---|---|---|
| B16 | **Tham quan toà nhà Linux** | Mỗi thư mục có một công dụng; cấu hình là file chữ | 10 phút |
| B17 | **Truy tìm kho báu** (`tao-kho-bau.sh`) | Đi lại bằng đường dẫn tương đối/tuyệt đối, file ẩn, `tail`, `grep` | 15 phút (rồi học viên tự chơi) |
| B18 | **rm mất luôn** + **dọn thư mục kế toán lộn xộn** (`tao-thu-muc-ke-toan.sh`) | Xoá không có thùng rác; `mkdir`, `mv`, `*` sắp xếp hồ sơ hàng loạt | 15 phút |

Hai script trong thư mục này **chỉ tạo file trong `~/kho-bau`, `/tmp/ket-sat-<tên>` và `~/ke-toan-lon-xon`**, không đụng tới file nào khác. File `.xlsx`/`.pdf` do script tạo là file chữ giả lập để thực hành.

---

## 0. Chuẩn bị (trước giờ học, ~10 phút)

1. Tạo lại máy ảo demo (Bài 03 đã xoá) và vào thử:
   ```bash
   multipass launch 24.04 --name demo-lop
   ```
2. Đưa 2 script vào máy ảo (chạy trên Mac, trong thư mục demo này):
   ```bash
   multipass transfer tao-kho-bau.sh tao-thu-muc-ke-toan.sh demo-lop:
   ```
3. **Gửi 2 file script cho học viên** (Zalo, email hoặc USB) để dùng trong LAB. File Lab có hướng dẫn chép vào máy Ubuntu của họ (Mac: `multipass transfer`).
4. Phóng to chữ Terminal (⌘ +) để cả lớp đọc được.

---

## 1. Demo B16: Tham quan toà nhà Linux (10 phút)

Chiếu slide **cây thư mục** cạnh Terminal. Vào máy ảo: `multipass shell demo-lop`.

```bash
cd / ; ls                    # đúng các "phòng" trên slide
cat /etc/hostname            # một file chữ chứa tên máy: cấu hình là file chữ
ls /etc | head               # rất nhiều file cấu hình
ls /var/log                  # phòng nhật ký
tail /var/log/dpkg.log       # 10 dòng ghi gần nhất: phần mềm vừa cài/gỡ
head /proc/cpuinfo           # file "ảo": Linux vẽ ra để mô tả CPU
ls /root                     # Permission denied: phòng giám đốc khoá cửa
touch /tmp/ai-cung-ghi-duoc.txt ; ls /tmp     # /tmp: bàn nháp chung
touch /opt/thu.txt           # Permission denied: kho thiết bị cần quyền quản lý
```
💬 Sau mỗi lệnh, chỉ lại “phòng” đó trên slide. Ở hai lệnh bị từ chối: “Vì sao? Câu trả lời ở Bài 05 (user và quyền).”
*(`| head` chỉ để cắt ngắn kết quả cho dễ nhìn, chưa cần giải thích.)*

---

## 2. Demo B17: Truy tìm kho báu (15 phút)

```bash
bash tao-kho-bau.sh
cat ~/kho-bau/bat-dau.txt
```
Làm mẫu **manh mối 1 → 2** cùng cả lớp, vừa làm vừa nói to:

```bash
cd ~/kho-bau
cd toa-nha/tang-2/phong-ke-toan     # đường dẫn TƯƠNG ĐỐI
pwd                                  # kiểm tra mình đang ở đâu
cat thu-1.txt
cd ../phong-nhan-su                  # .. = lên 1 cấp, rồi sang phòng bên cạnh
ls                                   # không thấy gì!
ls -a                                # thấy file ẩn .thu-2.txt
```
Dừng ở đây. Học viên tự chơi tiếp trong **LAB 2B**: `tail` đọc dòng cuối sổ kho → đường dẫn tuyệt đối vào `/tmp/ket-sat-<tên>` → `grep` tìm mật mã. Mỗi máy có **mật mã ngẫu nhiên khác nhau**: ai báo đúng mật mã máy mình trước là thắng 🏆.

Chơi lại: `bash tao-kho-bau.sh --lam-lai`

---

## 3. Demo B18: rm mất luôn + dọn thư mục kế toán (15 phút)

**3a. rm không có thùng rác**
```bash
cd ~
echo "so lieu quan trong" > quan-trong.txt
cat quan-trong.txt
rm quan-trong.txt
ls
cat quan-trong.txt           # No such file or directory: mất thật rồi
echo "lan 2" > quan-trong.txt
rm -i quan-trong.txt         # hỏi lại "remove regular file?" → gõ n để giữ lại
```
💬 “Không có thùng rác, không có Ctrl+Z. Kế toán luôn photo trước khi huỷ: `cp file file.bak`.”

**3b. Dọn thư mục kế toán lộn xộn** (làm mẫu tháng 01, học viên làm tháng 02–03 trong LAB 3C)
```bash
bash tao-thu-muc-ke-toan.sh
cd ~/ke-toan-lon-xon
ls                           # 21 file trộn lẫn
mkdir thang-01 thang-02 thang-03
ls *T01*                     # NHÌN TRƯỚC những file sẽ bị chuyển
mv *T01* thang-01/
ls thang-01
grep -r "ABC" .              # hoá đơn nào của Công ty ABC?
```
💬 “`*T01*` = mọi tên có chữ T01. Luôn `ls` với cùng mẫu trước khi `mv` hay `rm`.”

---

## 4. Câu hỏi kiểm tra nhanh

1. File cấu hình thường nằm ở đâu? Log ở đâu? → */etc · /var/log*
2. Đang ở `/home/lan/baocao`, gõ `cd ..` thì tới đâu? → */home/lan*
3. `cd toa-nha` và `cd /toa-nha` khác nhau thế nào? → *Tương đối (từ chỗ đang đứng) vs tuyệt đối (từ gốc).*
4. Vì sao `ls` không thấy `.thu-2.txt`? → *File ẩn (tên bắt đầu bằng dấu chấm), cần `ls -a`.*
5. Muốn xem các dòng mới nhất của một file log? → *`tail tên-file`*
6. `cp` và `mv` khác nhau thế nào? → *cp tạo bản sao, bản gốc còn; mv chuyển đi (hoặc đổi tên).*

## 5. Dọn dẹp

```bash
rm -rf ~/kho-bau /tmp/ket-sat-$USER ~/ke-toan-lon-xon    # chỉ 3 thư mục của bài này
```
Hoặc xoá hẳn máy ảo demo (trên Mac): `multipass delete demo-lop && multipass purge`.
