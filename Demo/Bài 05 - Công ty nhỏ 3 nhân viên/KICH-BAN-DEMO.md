# Kịch bản demo · Bài 05 · Công ty nhỏ 3 nhân viên

Ba demo, mỗi demo đi kèm một phần lý thuyết. Tất cả chạy trong **máy ảo học tập** (Multipass trên Mac), **không** chạy trên server thật.

Script `tao-cong-ty.sh` tạo sẵn một “công ty nhỏ”:

| Nhân vật | User | Nhóm | Được dùng sudo? |
|---|---|---|---|
| 👩 Chị Lan, kế toán trưởng | `lan` | `ketoan`, `sudo` | ✅ |
| 👨 Anh Hùng, kế toán | `hung` | `ketoan` | ❌ |
| 🧑 Em Minh, kinh doanh | `minh` | (không thuộc ketoan) | ❌ |

Mật khẩu cả 3 người: `hoc123` (mật khẩu giả, chỉ dùng trong máy ảo).
Thư mục `/srv/congty` có 2 file của Lan, nhóm `ketoan`, **cố tình để `644`** (bảng lương bị lộ) để Demo C sửa.

| Demo | Slide | Học viên thấy | Thời gian |
|---|---|---|---|
| A. User và sudo | trang 8 | `whoami`, `id`; không sudo bị từ chối; Lan xin ký được, Hùng thì không | 15 phút |
| B. Đọc quyền | trang 14 | Đọc `ls -l`; Hùng đọc được nhưng không sửa; Minh **cũng đọc được** bảng lương | 15 phút |
| C. Sửa quyền | trang 19 | Lan `chmod` khoá bảng lương; Minh bị chặn; Minh không tự chmod được | 15 phút |

---

## Chuẩn bị (trước giờ học)

1. Mở máy ảo (Bài 03). Đưa script vào máy ảo:
   - **Mac (Multipass):** `multipass transfer tao-cong-ty.sh demo-lop:` rồi `multipass shell demo-lop`
2. Chạy script (người dạy đang là user chính của máy ảo, có sudo):
   ```bash
   sudo bash tao-cong-ty.sh
   ```
   👀 Thấy danh sách 3 nhân viên và dòng `-rw-r--r-- 1 lan ketoan … bang-luong.xlsx`.
3. Mẹo trình chiếu: phóng to chữ terminal (`Cmd +` / `Ctrl +`), mỗi lần đổi người thì dừng lại chỉ vào **dấu nhắc** (`lan@…$`, `hung@…$`).

> Đổi sang một người: `su - ten` (gõ mật khẩu `hoc123`, khi gõ **không hiện chữ**). Quay về: `exit`.

---

## Demo A · User và sudo (slide 8)

```bash
su - lan
whoami                 # → lan
id                     # → … groups=…(lan),27(sudo),100(users),…(ketoan)
apt install htop       # → … Permission denied … are you root?
sudo apt install htop  # → [sudo] password for lan:   (gõ hoc123) → cài được
exit

su - hung
id                     # → không có "sudo" trong groups
sudo apt install htop  # → [sudo] password for hung:  (gõ hoc123)
                       # → hung is not in the sudoers file.
exit
```

Câu chốt:
- “Không có sudo thì Linux hỏi: **are you root?** (anh có phải giám đốc không?)”
- “sudo hỏi mật khẩu **của chính Lan**, không phải của root.”
- “Hùng không có tên trong danh sách nên **không xin ký được**.”

**Thêm (nếu còn giờ): xem sổ nhật ký**
```bash
sudo tail /var/log/auth.log
```
Thấy các dòng ghi lại lần Lan cài htop, và lần Hùng bị từ chối. Nếu máy không có file này thì bỏ qua bước này.

---

## Demo B · Đọc quyền (slide 14)

```bash
ls -l /srv/congty
# -rw-r--r-- 1 lan ketoan  77 … bang-luong.xlsx
# -rw-r--r-- 1 lan ketoan  61 … quy-che.txt
```
Dừng lại, để học viên **tự đọc** theo 3 bước trước khi chạy tiếp: ai đọc được, ai sửa được?

```bash
su - hung
cat /srv/congty/bang-luong.xlsx                   # đọc được (cùng phòng có r)
echo "Hung sua" >> /srv/congty/bang-luong.xlsx    # → Permission denied (cùng phòng không có w)
exit

su - minh
cat /srv/congty/bang-luong.xlsx                   # 😱 đọc được! (người khác có r)
exit
```
Câu hỏi cho học viên: “Ô nào làm Minh đọc được? Muốn chặn thì tắt ô nào?” → ô **r** của nhóm **người khác**.

**Thêm:** nối lại câu hỏi đầu bài.
```bash
ls -ld /root    # drwx------ … root root … /root
ls /root        # → Permission denied (người khác không có x → không bước vào được)
```

---

## Demo C · Sửa quyền (slide 19)

```bash
su - lan
cd /srv/congty
chmod o-r bang-luong.xlsx     # tắt ô đọc của người khác
chmod g+w bang-luong.xlsx     # bật ô sửa cho cùng phòng
ls -l                          # -rw-rw---- … bang-luong.xlsx
exit

su - hung
echo "Hung sua" >> /srv/congty/bang-luong.xlsx   # giờ sửa được
cat /srv/congty/bang-luong.xlsx                    # dòng cuối là "Hung sua"
exit

su - minh
cat /srv/congty/bang-luong.xlsx            # → Permission denied ✅
chmod 644 /srv/congty/bang-luong.xlsx      # → Operation not permitted (không phải chủ file)
exit
```

**Làm lại bằng dạng số** (Lan): `chmod 640 /srv/congty/bang-luong.xlsx` → `-rw-r-----`: Hùng lại chỉ đọc, không sửa.

**chown (cần sudo):** người dạy (user chính) gõ
```bash
sudo chown hung /srv/congty/quy-che.txt
ls -l /srv/congty      # quy-che.txt giờ thuộc hung
```

---

## Dọn dẹp sau giờ học

```bash
sudo bash tao-cong-ty.sh --don-dep     # gõ "co" để đồng ý
```
Script xoá 3 user, nhóm `ketoan` và thư mục `/srv/congty`. Phần mềm `htop` đã cài thì giữ lại cũng được (`sudo apt remove htop` nếu muốn gỡ).

Muốn làm lại từ đầu: chạy lại `sudo bash tao-cong-ty.sh`.
