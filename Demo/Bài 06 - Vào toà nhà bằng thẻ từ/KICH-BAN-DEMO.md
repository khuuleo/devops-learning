# Kịch bản demo · Bài 06 · SSH: vào toà nhà bằng thẻ từ

**Mục tiêu:** học viên tận mắt thấy cùng một lệnh `ssh ubuntu@IP`, trước khi dán mẫu thẻ thì bị từ chối, sau khi dán thì vào thẳng.

- Dùng máy ảo `demo-lop` của người dạy (Bài 03).
- **Không cần script.** Mọi lệnh gõ tay, chậm, đọc to từng câu trả lời.

## Chuẩn bị (5 phút trước buổi)

1. `multipass list`: `demo-lop` phải **Running**. Nếu Stopped thì `multipass start demo-lop`.
2. Muốn học viên thấy cảnh "chưa có thẻ" thật, người dạy cần một máy chưa từng dán mẫu thẻ của mình.
   - Cách nhanh nhất: mở `multipass shell demo-lop`, chạy `cat ~/.ssh/authorized_keys`.
   - Nếu đã có dòng `ssh-ed25519 …` của người dạy, làm demo trên một máy ảo mới: `multipass launch --name demo-the` (khoảng 2 phút). Đổi `demo-lop` thành `demo-the` trong các bước dưới.
3. Tăng cỡ chữ Terminal (⌘+) và chia màn hình: Terminal bên trái, slide bên phải.

## Diễn biến (~12 phút)

| # | Người dạy gõ (ở đâu) | Học viên thấy |
|---|---|---|
| 1 | `multipass list` (Mac) | Cột IPv4, vd `192.168.64.5` |
| 2 | `ssh ubuntu@192.168.64.5` (Mac) | Hỏi `(yes/no/[fingerprint])?` → gõ `yes` → **`Permission denied (publickey).`** |
| 3 | `ls ~/.ssh` (Mac) | Đã có `id_ed25519` và `.pub` (người dạy có thẻ từ lâu). Nói: "học viên sẽ tự làm thẻ của mình bằng `ssh-keygen`" |
| 4 | `cat ~/.ssh/id_ed25519.pub` (Mac), bôi đen, ⌘C | Một dòng dài bắt đầu bằng `ssh-ed25519`. Nhấn mạnh: chỉ đưa file **.pub** |
| 5 | `multipass shell demo-lop` | Dấu nhắc đổi thành `ubuntu@demo-lop:~$` |
| 6 | `cp ~/.ssh/authorized_keys ~/.ssh/authorized_keys.bak` | Không in gì: đã sao lưu |
| 7 | `vi ~/.ssh/authorized_keys`: `i`, mũi tên tới cuối dòng, Enter, ⌘V, Esc, `:wq` | Học viên nhìn: có sẵn **1 dòng** của Multipass, chỉ **thêm** dòng thứ 2 |
| 8 | `cat ~/.ssh/authorized_keys` rồi `exit` | Đúng 2 dòng |
| 9 | `ssh ubuntu@192.168.64.5` (Mac) | **Vào thẳng**, không hỏi gì. Dấu nhắc `ubuntu@demo-lop:~$` |
| 10 | `exit`, rồi `echo "Xin chao server" > loi-chao.txt` và `scp loi-chao.txt ubuntu@192.168.64.5:` | `loi-chao.txt 100% …` |
| 11 | `ssh ubuntu@192.168.64.5` rồi `ls` | Thấy `loi-chao.txt` nằm trên máy ảo |

Câu hỏi cho học viên:
- Sau bước 2: "Máy ảo có trả lời không?" (Có, nó từ chối, nghĩa là cửa 22 mở.)
- Sau bước 9: "Thứ gì vừa thay đổi?" (Chỉ một dòng chữ trong `authorized_keys`.)

## Thêm nếu còn giờ: cảnh báo đổi toà nhà (~5 phút)

Chỉ làm trên máy `demo-the`, **không làm trên `demo-lop`**, vì `demo-lop` có dữ liệu của Bài 04–05.

1. `multipass delete --purge demo-the` rồi `multipass launch --name demo-the`. Xem IP bằng `multipass list`: cảnh báo chỉ hiện nếu máy mới nhận lại **đúng IP cũ** (hay gặp, nhưng không chắc chắn).
2. `ssh ubuntu@<IP>`: hiện khung `WARNING: REMOTE HOST IDENTIFICATION HAS CHANGED!`
   - Giải thích: máy bạn nhớ "khuôn mặt" của toà nhà cũ ở địa chỉ này, giờ toà nhà khác. Với server thật, đây là dấu hiệu phải dừng lại hỏi người quản lý.
3. Người dạy tự xoá trí nhớ cũ bằng `ssh-keygen -R <IP>` (học viên chưa cần nhớ lệnh này), rồi SSH lại.

## Sự cố hay gặp khi học viên làm LAB

- **Vẫn `Permission denied (publickey)` sau LAB 2:**
  - `multipass shell ubuntu-cua-toi` → `cat ~/.ssh/authorized_keys`. Thường do dán thiếu một đoạn của dòng, hoặc dán nhầm file không có `.pub`.
  - Sửa lại bằng `vi`.
- **Lỡ xoá dòng của Multipass, vẫn đang ở trong máy ảo:** chạy `cp ~/.ssh/authorized_keys.bak ~/.ssh/authorized_keys`.
- **Đã thoát ra mà `multipass shell` báo lỗi xác thực:**
  - Nếu dòng của học viên vẫn còn: `ssh ubuntu@IP` vẫn vào được. Từ đó chạy `cp ~/.ssh/authorized_keys.bak ~/.ssh/authorized_keys`, rồi thêm lại dòng của mình.
- **`ssh-keygen` tạo `id_ecdsa` thay vì `id_ed25519`:** máy dùng OpenSSH mới. Dùng `cat ~/.ssh/id_ecdsa.pub`, mọi thứ khác giống hệt.
- **`scp` báo `No such file or directory`:** đang đứng sai thư mục trên Mac. Kiểm tra bằng `ls` trước khi scp.
- **Quên dấu `:`:** trên Mac xuất hiện file tên `ubuntu@192.168.64.5`. Đổi tên nó (`mv`) hoặc để đó, chạy lại lệnh có dấu `:`.
