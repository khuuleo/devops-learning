# Kịch bản demo · Bài 07 · Đi chợ phần mềm

**Mục tiêu (buổi 1):** học viên thấy cùng một chữ `tree` lần lượt *chưa có → cài → chạy được → gỡ → lại chưa có*. Sau đó thấy chỉ một lệnh là máy ảo thành web server.

- Dùng máy ảo `demo-lop` của người dạy.
- **Không cần script.**
- Đã chạy thử từng lệnh và các thông báo lỗi trên Ubuntu 24.04.

## Chuẩn bị (5 phút trước buổi)

1. `multipass list`: `demo-lop` phải Running. Ghi lại IP.
2. Vào máy: `ssh ubuntu@IP` (Bài 06) hoặc `multipass shell demo-lop`.
3. Đảm bảo `tree` **chưa** cài. Gõ `tree`, nếu chạy được thì `sudo apt remove tree` trước giờ học.
4. Kiểm tra `nginx` **chưa** cài: mở `http://IP` trên trình duyệt phải **không** vào được.
   - Nếu đã có nginx thì làm phần 2 trên máy ảo khác, hoặc bỏ phần 2.
5. Mở sẵn một tab trình duyệt trống trên Mac để dùng ở phần 2.

## Phần 1 · tree (~8 phút)

| # | Người dạy gõ (trong máy ảo) | Học viên thấy |
|---|---|---|
| 1 | `tree` | `Command 'tree' not found, but can be installed with:` và 2 dòng gợi ý (snap, apt). Chỉ vào dòng **apt** |
| 2 | `sudo apt update` | Các dòng `Hit:` / `Get:`, cuối là `Reading package lists... Done`. Hỏi: "Đã cài gì chưa?" (chưa) |
| 3 | `sudo apt install tree` | `The following NEW packages will be installed: tree`, rồi `Setting up tree`. Không hỏi Y/n vì món nhỏ, không kèm phụ kiện |
| 4 | `tree ~/so-tay` | Cây thư mục của Bài 04 |
| 5 | `apt remove tree` (cố tình quên sudo) | `… are you root?` |
| 6 | `sudo apt remove tree` → gõ `Y` | `The following packages will be REMOVED: tree` |
| 7 | `tree` | Lại báo chưa có. Có thể thấy `/usr/bin/tree: No such file or directory` vì máy còn nhớ chỗ cũ, cũng nghĩa là đã gỡ |

## Phần 2 · nginx (~5 phút)

| # | Người dạy làm | Học viên thấy |
|---|---|---|
| 1 | Trên Mac mở `http://IP` | Trình duyệt báo không kết nối được: máy ảo chưa có web server |
| 2 | `sudo apt install ngnix` (cố tình gõ sai) | `E: Unable to locate package ngnix` |
| 3 | `sudo apt install nginx` | `additional packages: nginx-common`, câu hỏi `[Y/n]` → gõ `Y` → `Setting up nginx` |
| 4 | Tải lại trang `http://IP` | **Welcome to nginx!** |

Câu hỏi cho học viên:
- Sau phần 2: "Trang này nằm ở máy nào?" (Máy ảo. Trình duyệt trên Mac chỉ đi tới xem, như Bài 01.)
- Giữ nginx lại, Bài 09 dùng tiếp.

## Phần 3 · Buổi 2: bật, tắt, lịch trực (~10 phút)

Chia màn hình: Terminal (đã SSH vào máy ảo) và trình duyệt `http://IP`. Sau mỗi lệnh, tải lại trình duyệt.

| # | Người dạy gõ (trong máy ảo) | Học viên thấy |
|---|---|---|
| 1 | `systemctl status nginx` | Chỉ vào 2 dòng: `Loaded: … enabled` và `Active: active (running)`. Màn hình dừng có `(END)` thì bấm `q` |
| 2 | `sudo systemctl stop nginx` | Không in gì. Trình duyệt: không kết nối được |
| 3 | `sudo systemctl start nginx` | Trình duyệt: Welcome hiện lại |
| 4 | `sudo systemctl disable nginx` rồi `systemctl is-enabled nginx` | Vài dòng có `Removed`, rồi `disabled`. Trình duyệt **vẫn chạy**: hỏi học viên vì sao |
| 5 | `sudo reboot` | SSH bị ngắt (`Connection … closed`). Chờ ~30 giây. SSH lại sớm quá thì thấy `Connection refused` (kiểu 3 của Bài 06): chờ thêm |
| 6 | SSH lại, `systemctl status nginx` | `inactive (dead)`. Trình duyệt không vào được |
| 7 | `sudo systemctl enable nginx`, `systemctl is-enabled nginx`, `sudo reboot` | `Created symlink`, `enabled`. Sau khi khởi động lại: `active (running)`, trình duyệt có Welcome |

Câu hỏi chốt: "Cài phần mềm xong, muốn nó chạy được qua mọi lần khởi động lại thì cần mấy chữ?" (Đã cài, đang `active`, và `enabled`.)

**Cảnh báo:** đừng `stop` hay `disable` dịch vụ `ssh` khi đang SSH vào. Lỡ làm thì vào lại bằng `multipass shell` rồi `sudo systemctl start ssh`.

## Phần 4 · Buổi 3: sửa cấu hình, restart hay reload (~12 phút)

Chia màn hình: Terminal (trong máy ảo) và trình duyệt. Mở sẵn 2 tab: `http://IP` và `http://IP:8080`.

| # | Người dạy gõ (trong máy ảo) | Học viên thấy |
|---|---|---|
| 1 | `systemctl status nginx` | Ghi Main PID lên bảng |
| 2 | `grep listen /etc/nginx/sites-available/default` | Dòng 22–23 `listen 80 …` và `listen [::]:80 …` |
| 3 | `sudo cp /etc/nginx/sites-available/default ~/default.bak` | Không in gì: đã sao lưu |
| 4 | `sudo vi /etc/nginx/sites-available/default`: 80 → 8080 ở 2 dòng, **cố tình xoá dấu `;`** cuối dòng 22, `:wq` | Trình duyệt `http://IP` **vẫn** vào được: nginx chưa đọc tờ mới |
| 5 | `sudo nginx -t` | `[emerg] invalid parameter "listen" in /etc/nginx/sites-enabled/default:23`, `test failed`. Hỏi: "Giờ reload có được không?" (Không) |
| 6 | `sudo vi …` thêm lại dấu `;`, rồi `sudo nginx -t` | `syntax is ok`, `test is successful` |
| 7 | `sudo systemctl reload nginx`, rồi `systemctl status nginx` | `http://IP` không vào được, `:8080` thấy Welcome. Main PID **giống** số trên bảng |
| 8 | `sudo systemctl restart nginx`, rồi `systemctl status nginx` | Main PID **số mới**, giờ `since` là vừa xong |
| 9 | `sudo cp ~/default.bak /etc/nginx/sites-available/default`, `sudo nginx -t`, `sudo systemctl reload nginx` | Cửa 80 lại có Welcome |

Câu chốt: "4 bước lần nào cũng vậy?" (Sao lưu → sửa → `nginx -t` → `reload`.)

**Nếu còn giờ:** nói về chuyện restart khi file đang sai. Có thể làm trên máy `demo-the`, không làm trên `demo-lop`.
- Cố tình để file sai rồi `sudo systemctl restart nginx`.
- Kết quả: `Job for nginx.service failed`, `status` báo `failed`, web chết hẳn.
- Trả lại bằng `cp ~/default.bak …` rồi `start`.

## Sự cố hay gặp khi học viên làm LAB

- **`Could not get lock /var/lib/dpkg/lock-frontend … held by process …`:** máy ảo vừa bật đang tự cập nhật ngầm. Chờ 1–2 phút rồi chạy lại. Không xoá file lock.
- **`Temporary failure resolving 'archive.ubuntu.com'`:** máy ảo không ra được mạng.
  - Kiểm tra Wi-Fi của Mac.
  - Thử `ping -c 3 google.com` trong máy ảo (Bài 02).
- **Mac chip M1/M2/M3:** các dòng `Hit:` ghi `ports.ubuntu.com` thay vì `archive.ubuntu.com`. Bình thường, chỉ là kho cho loại chip khác.
- **LAB 4: `nginx -t` báo `failed`:**
  - Đọc số dòng sau dấu `:` rồi mở lại `sudo vi`. Hay gặp: mất dấu `;`, gõ `808O` (chữ O) thay vì số 0, lỡ xoá dấu `{`.
  - Rối quá thì trả lại `sudo cp ~/default.bak /etc/nginx/sites-available/default`.
- **LAB 4: reload xong mà `:8080` không vào được:**
  - `grep listen /etc/nginx/sites-available/default` xem đã lưu chưa (quên `:wq`).
  - Gõ đúng `http://IP:8080`.
- **Sau `sudo reboot`, SSH mãi không vào được:**
  - Trên Mac chạy `multipass list`: máy phải Running, IP có thể đổi.
  - Vẫn không được thì vào bằng `multipass shell ubuntu-cua-toi`.
- **Trình duyệt không mở được trang nginx:**
  - Kiểm tra lại IP bằng `multipass list`.
  - Gõ đúng `http://`, không phải `https://`.

## Phần 5: Thực hành tổng hợp, ca trực sự cố (~20 phút)

Dùng với slide "Ca trực sự cố" trong phần Thực hành tổng hợp. Người dạy đóng vai đồng nghiệp phá máy: mở **một cửa sổ Terminal riêng**, `ssh` vào máy ảo của học viên. Học viên quay đi lúc người dạy gõ. Người dạy chỉ nói triệu chứng, học viên tự dò theo thứ tự ⑤ → ④ → ③ và nói được "lỗi ở bước nào" trước khi sửa.

**Chuẩn bị (1 lần):**

```
sudo cp /etc/nginx/sites-available/default ~/default.goc
```

| Ca | Người dạy gõ | Nói với học viên | Học viên cần tìm ra |
|---|---|---|---|
| 1 | `sudo systemctl stop nginx` | "Web không vào được" | `status` → `inactive (dead)` → `start` |
| 2 | `sudo systemctl disable nginx` rồi `sudo reboot` | "Sáng nay máy khởi động lại, web không lên" | `status` → `inactive`, dòng Loaded `disabled` → `enable` + `start` |
| 3 | `sudo sed -i '22s/;$//' /etc/nginx/sites-available/default` rồi `sudo systemctl restart nginx` | "Web chết, start cũng không được" | `status` → `failed`; `sudo nginx -t` báo dòng 23 → thêm `;` cuối dòng 22 → `nginx -t` → `start` |
| 4 | `sudo sed -i 's/listen 80 /listen 8081 /; s/:80 /:8081 /' /etc/nginx/sites-available/default` rồi `sudo systemctl reload nginx` | "Đèn vẫn sáng mà không vào được" | `status` active → `grep listen …` → cửa 8081 → `http://IP:8081`, hoặc sửa lại 80 + `nginx -t` + `reload` |

Đã thử trên Ubuntu 24.04: lệnh `sed` ca 3 làm `nginx -t` báo `invalid parameter "listen" in /etc/nginx/sites-enabled/default:23`; lệnh `sed` ca 4 chỉ đổi 2 dòng 22–23 (các dòng có `#` không bị đụng).

**Hết ca, trả máy về như cũ:**

```
sudo cp ~/default.goc /etc/nginx/sites-available/default
sudo nginx -t
sudo systemctl enable nginx
sudo systemctl restart nginx
```

Kiểm tra: `http://IP` thấy Welcome, `systemctl is-enabled nginx` in `enabled`.

**LAB 6 (cmatrix):** `sudo apt install cmatrix` có thể hỏi `[Y/n]` vì apt kéo thêm gói `kbd`. Thoát cmatrix bằng Ctrl+C hoặc `q`. Sổ `~/so-cai-dat.txt` để lại, Bài 08 ghi tiếp.
