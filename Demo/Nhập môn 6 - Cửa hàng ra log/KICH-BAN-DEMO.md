# Kịch bản demo · Nhập môn 6 · Terminal nâng cao

**Bộ đồ nghề:** `sinh-log.sh` (cửa hàng giả "Bánh mì Sang") và 3 file log mẫu trong `log-mau/` (để xem trước; script đã chứa sẵn cả 3).

- Script chỉ tạo và ghi vào `~/cua-hang`. Nó không xoá gì.
- Chạy lại nhiều lần cũng không mất sổ cũ: sổ hôm nay chỉ được ghi thêm.
- Muốn học lại từ đầu thì đổi tên thư mục: `mv ~/cua-hang ~/cua-hang-cu`. Không cần xoá.

## Chuẩn bị (5 phút trước buổi)

0. Máy người dạy và máy học viên đều dùng **Oh My Zsh, theme mặc định**: dấu nhắc `➜  ~`, mũi tên đỏ khi lệnh vừa rồi lỗi. Cách cài: xem `Demo/Nhập môn 5 - Chuột và lệnh/KICH-BAN-DEMO.md`.

1. Copy `sinh-log.sh` vào `~/Downloads` của máy người dạy.
   - Học viên tải bằng nút **⬇️ Tải sinh-log.sh** ở trang "Mở một cửa hàng giả", hoặc người dạy gửi qua AirDrop.
2. Chạy thử `bash ~/Downloads/sinh-log.sh`, chờ vài giây rồi bấm `Ctrl+C`.
3. Tăng cỡ chữ Terminal (⌘+) để chiếu cho dễ nhìn.

## Phần 1 · Buổi 1: 3 cửa sổ, một cửa hàng (~10 phút)

Xếp 3 cửa sổ Terminal cạnh nhau. Mở cửa sổ mới bằng ⌘N.

| Cửa sổ | Người dạy gõ | Học viên quan sát |
|---|---|---|
| 1 · Quầy bán hàng | `bash ~/Downloads/sinh-log.sh` | Dòng "🟢 Đang bán hàng... đã ghi N dòng", N tăng mỗi 2 giây |
| 3 · Màn hình theo dõi | `tail -f ~/cua-hang/log/app.log` | Cứ 2 giây hiện một dòng mới |
| 2 · Người trực ca | `cd ~/cua-hang` rồi `tail -n 5 log/app.log` | 5 dòng cuối, giống với cửa sổ 3 |
| 2 | `cat cua-hang.conf` | `thanh_toan=bat` |
| 2 | `vi cua-hang.conf`, sửa `bat` → `tat` (i, mũi tên, Backspace, gõ, Esc, `:wq`) | Cửa sổ 1 đổi thành `(thanh_toan=tat)`. Cửa sổ 3 bắt đầu có `ERROR POST /thanh-toan 500` |
| 2 | `grep ERROR log/app.log \| wc -l`, chờ 20 giây, bấm ↑ Enter | Con số tăng: lỗi vẫn đang xảy ra |
| 2 | `vi cua-hang.conf`, sửa lại `bat`, `:wq` | Cửa sổ 3 hết lỗi thanh toán. Thỉnh thoảng vẫn có lỗi logo 404, đó là bình thường |
| 3 | `Ctrl+C` | Chỉ thôi xem. Cửa sổ 1 vẫn bán hàng |

Câu hỏi cho học viên:
- "Lỗi bắt đầu lúc mấy giờ?" Trả lời bằng `grep "thanh-toan 500" log/app.log | head -n 1`.
- Cho học viên đoán con số trước khi chạy `wc -l`.

## Phần 2 · Buổi 2: Terminal của người làm thật (~8 phút)

Dọn trước nếu lịch sử có thông tin riêng (mật khẩu, địa chỉ khách hàng).

1. `history | grep ssh`: không ai nhớ địa chỉ máy chủ, ai cũng lục lịch sử.
2. `Ctrl+R`, gõ `tail`: lệnh xem log dài hiện ra sau 4 chữ.
   - `!!` rồi Enter: Oh My Zsh chỉ **điền lại** lệnh cũ (để mình xem trước), Enter lần nữa mới chạy.
3. `alias`: Oh My Zsh có sẵn rất nhiều tên tắt (`ll`, `la`, …), cộng thêm tên tắt người dạy tự đặt ở công ty. Người làm thật dùng alias rất nhiều.
4. `tail -n 5 ~/.zshrc`: alias chỉ là vài dòng chữ trong một file.
5. `grep ERROR ~/cua-hang/log/app.log > loi.txt` rồi `cat loi.txt`: màn hình im lặng, kết quả nằm trong file.
   - Nhấn mạnh: không bao giờ dùng `>` vào file log.

## Đáp án cố định (sổ hôm qua và sổ cũ không đổi)

| Câu hỏi | Lệnh | Đáp án |
|---|---|---|
| Sổ hôm qua bao nhiêu dòng | `wc -l log/app-hom-qua.log` | 110 |
| Dòng đầu / dòng cuối | `head -n 1` / `tail -n 1` | 08:05:37 / 14:09:02 |
| Số dòng ERROR hôm qua | `grep ERROR log/app-hom-qua.log \| wc -l` | 19 (14 thanh toán + 5 logo) |
| Có `-i` | `grep -i error log/app-hom-qua.log \| wc -l` | 24 (thêm 5 dòng WARN "Error ket noi") |
| Đơn DH1007 | `grep -r DH1007 log` | `log/cu/app-2026-12-26.log`, 26/12 lúc 09:17:26, khách tuan |
| Sự cố hôm qua | `grep "thanh-toan 500" log/app-hom-qua.log \| head -n 1` (rồi `tail -n 1`, `wc -l`) | 10:16:37 → 10:34:27, 14 lần |
| Khách minh | `grep minh log/app-hom-qua.log \| wc -l` | 21 (2 dòng lỗi) |
| Lỗi 2 sổ cũ | `grep ERROR log/cu/*.log \| wc -l` | 6 (25/12: 5, 26/12: 1) |
| Số file log | `find . -name "*.log"` | 4 |

## Sự cố hay gặp

- **`bash: sinh-log.sh: No such file or directory`**: file không nằm trong Downloads. Gõ `ls ~/Downloads` để tìm.
- **File tải về có thêm đuôi `.txt`** (`ls ~/Downloads` để xem): chạy `bash ~/Downloads/sinh-log.sh.txt`, vẫn chạy được.
- **Sửa conf xong mà không thấy lỗi**: kiểm tra `cat cua-hang.conf`. Thường do quên `:wq`, hoặc gõ thừa dấu cách.
- **`Ctrl+C` ở cửa sổ 1**: là đóng cửa hàng. Chạy lại lệnh `bash` để mở lại.
- **Lỡ `>` vào app.log**: sổ hôm nay mất, nhưng script vẫn ghi tiếp. Sổ hôm qua không bị ảnh hưởng.
