# Kịch bản demo · Bài 08 · Hàng xách tay

**Mục tiêu:** cùng một phần mềm `jq`, học viên thấy hai đường mua.
- **Cửa hàng (`apt`):** 1 lệnh, bản cũ hơn.
- **Xách tay:** 5 bước, bản mới nhất.

Thêm một lần **cố tình tải nhầm loại máy** để thấy *Exec format error*.

Dùng máy ảo `demo-lop`, không cần script. Đã chạy thử trên Ubuntu 24.04 (máy amd64), file mẫu tải về thật từ trang của hãng:
- Tải về chưa có quyền x, chạy báo `Permission denied`.
- Tải nhầm loại máy thì báo `Exec format error`.
- `jq --version` in `jq-1.8.2` (12/2026).

## Chuẩn bị (5 phút trước buổi)

1. `ssh ubuntu@IP` vào `demo-lop`. Chạy `dpkg --print-architecture` để biết máy demo là `arm64` hay `amd64`. Bảng dưới viết cho **arm64** (Mac chip M).
2. Kiểm tra chưa có jq: `jq --version` phải báo chưa có. Nếu có thì:
   - `sudo apt remove jq` (bản apt).
   - `sudo rm /usr/local/bin/jq` (bản tay).
3. Mở sẵn trên trình duyệt trang **github.com/jqlang/jq/releases**, kéo xuống phần **Assets**: thấy danh sách file theo loại máy (`jq-linux-amd64`, `jq-linux-arm64`, `jq-macos-…`, `jq-windows-…`).

## Diễn biến (~12 phút)

| # | Người dạy gõ (trong máy ảo) | Học viên thấy |
|---|---|---|
| 1 | `sudo apt install jq` rồi `jq --version` | Bản trong kho, vd `jq-1.7.1` |
| 2 | Chỉ vào trang Releases | Bản mới hơn, mỗi loại máy một file. Hỏi: "Muốn bản mới thì làm sao?" |
| 3 | `sudo apt remove jq` → `Y` | Gỡ bản apt cho sạch |
| 4 | `dpkg --print-architecture` | `arm64` |
| 5 | `wget https://github.com/jqlang/jq/releases/latest/download/jq-linux-amd64` (**cố tình** file amd64) | `… saved` |
| 6 | `chmod +x jq-linux-amd64` rồi `./jq-linux-amd64 --version` | `cannot execute binary file: Exec format error`. Liên tưởng phích cắm Mỹ, ổ cắm Việt Nam |
| 7 | `mv jq-linux-amd64 jq-sai-loai` (đổi tên để khỏi lẫn) | Không in gì |
| 8 | `wget …/jq-linux-arm64`, `ls -l jq-linux-arm64` | `-rw-rw-r--`: không có x |
| 9 | `./jq-linux-arm64 --version` | `Permission denied` |
| 10 | `chmod +x jq-linux-arm64`, `./jq-linux-arm64 --version` | `jq-1.8.2`: bản mới hơn bản apt |
| 11 | `sudo mv jq-linux-arm64 /usr/local/bin/jq`, `cd /tmp`, `jq --version` | Chạy được ở bất cứ đâu |
| 12 | `echo '{"ten":"Lan","phong":"ke-toan"}' \| jq .ten` | `"Lan"`: jq làm được gì, một câu cho vui |

Câu hỏi chốt: "Mai hãng ra bản mới, ai cập nhật jq cho mình?" Không ai cả: phải tự làm lại bước 8–11. Vì vậy có trong kho và đủ dùng thì ưu tiên `apt`.

Dọn sau demo: `rm ~/jq-sai-loai`. Giữ `/usr/local/bin/jq` lại nếu muốn dùng ở bài sau.

## Sự cố hay gặp khi học viên làm LAB

- **`404 Not Found` khi `wget`:** gõ sai link. Hay gặp nhất là sai tên file (`jq-linux-arm64`, có 2 dấu gạch ngang) hoặc thiếu `/latest/download/`.
- **`Temporary failure resolving 'github.com'`:** máy ảo không ra mạng. Kiểm tra như Bài 07.
- **Tải 2 lần:** lần sau `wget` lưu thành `jq-linux-arm64.1`. Dùng file không có `.1`, hoặc `ls` để xem.
- **`mv: cannot move … Permission denied`:** quên `sudo`. `/usr/local/bin` thuộc về root (Bài 05).
- **Học viên đã `apt install jq` ở Bài 07:** `jq --version` vẫn ra bản tay, vì `/usr/local/bin` đứng trước `/usr/bin` trong `$PATH`. Xem bài tập E-5.
