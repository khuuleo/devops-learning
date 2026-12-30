# Kịch bản demo · Nhập môn 5 · Chuột hay lệnh nhanh hơn? (buổi 1) · Terminal và Finder cạnh nhau (buổi 2)

Slide 11 của `07 - Nhập môn 5 - Làm quen Terminal.html`. Khoảng 10 phút.

## Trước buổi 1: cài Oh My Zsh cho máy học viên (5 phút, làm một lần)
Cả series vẽ dấu nhắc theo **Oh My Zsh, theme mặc định**: `➜  ~`. Cài trước để màn hình học viên giống slide.

1. Mở Terminal trên máy học viên, dán lệnh cài chính thức (lấy từ trang ohmyz.sh):
   `sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"`
2. Máy hỏi đổi shell thì trả lời `Y`. Xong thấy dấu nhắc `➜  ~`.
3. Thử `cd Downloads`: dấu nhắc thành `➜  Downloads`. Gõ sai `lss`: mũi tên chuyển **đỏ**.

Không cài cũng học được: dấu nhắc sẽ là `ten@May-Mac ~ %`, mọi lệnh gõ y hệt.

## Mục tiêu
Học viên **tự cảm nhận** vì sao DevOps dùng Terminal: một dòng lệnh làm được việc của hàng chục cú click. Và thấy rằng Terminal làm việc trên **đúng những thư mục** họ vẫn thấy bằng chuột.

## Chuẩn bị
- Máy người dạy (Mac) mở sẵn Terminal, phóng to chữ (`⌘ +`).
- Học viên dùng máy của mình, mở Finder / File Explorer ở Desktop.
- Một đồng hồ bấm giờ (điện thoại).

## Các bước
1. **Học viên bằng chuột** (bấm giờ): trên Desktop tạo thư mục `bao-cao-2026`, trong đó tạo 12 thư mục `thang-01` … `thang-12` (chuột phải → New Folder → gõ tên). Ghi lại thời gian.
2. **Người dạy bằng lệnh** (bấm giờ), gõ chậm, đọc to từng lệnh:
   ```bash
   cd ~/Desktop
   mkdir bao-cao-2026-lenh
   cd bao-cao-2026-lenh
   mkdir thang-{01..12}
   ls
   open .
   ```
   `open .` mở Finder ngay tại thư mục vừa tạo: thấy đủ 12 thư mục, tên đều tăm tắp.
3. **So sánh**: chuột ~1–2 phút và dễ gõ nhầm; lệnh ~vài giây.
4. **Câu hỏi mở rộng**: “Nếu cần 10 năm × 12 tháng = 120 thư mục thì sao?”
   ```bash
   mkdir -p nam-{2026..2035}/thang-{01..12}
   ls nam-2030
   ```
   Vẫn **một dòng**. (Chỉ cần cho xem, không bắt học viên nhớ `-p` hay `{…}`.)


## Dọn dẹp
Kéo hai thư mục `bao-cao-2026` và `bao-cao-2026-lenh` vào Thùng rác (bằng chuột, để học viên thấy thư mục tạo bằng lệnh vẫn xoá bằng chuột được).


---

# Buổi 2 · Terminal và Finder cạnh nhau

Slide “Demo: Terminal và Finder cạnh nhau” của buổi 2. Khoảng 10 phút.

## Mục tiêu
Học viên thấy mỗi lệnh làm việc với file (`touch`, `vi`, `cp`, `mv`, `rm`) thay đổi **đúng thư mục** họ thấy trong Finder, và `rm` **không** để lại gì trong Thùng rác.

## Chuẩn bị
Màn hình chia đôi: Terminal bên trái, Finder bên phải (chiếu lên cho học viên).

## Các bước (gõ chậm, đọc to từng lệnh)
1. `cd ~/Desktop` → `mkdir bao-cao-demo` → `cd bao-cao-demo` → `open .` : Finder mở đúng thư mục trống.
2. `touch thang-01.txt` : Finder hiện ngay một file 0 byte.
3. `vi thang-01.txt` → bấm `i` → gõ `Doanh thu thang 01: 120 trieu` → `Esc` → `:wq` → Enter. Trong Finder chọn file, bấm **Space** (xem nhanh): thấy đúng dòng vừa gõ.
4. `cp thang-01.txt thang-02.txt` : có thêm bản photo.
5. `mv thang-02.txt thang-02-ban-nhap.txt` : bản photo đổi tên ngay trong Finder.
6. `ls` → `rm thang-02-ban-nhap.txt` : file biến mất. Mở **Thùng rác**: không có.
7. (Nếu còn giờ) cố tình mở `vi`, gõ bậy, rồi `Esc` `:q!` : file không đổi. Nhấn mạnh: kẹt trong vi thì luôn là **Esc rồi :q!**.

## Dọn dẹp
`cd ~/Desktop` → `ls` → `rm -r bao-cao-demo` (đọc to: “nhìn trước rồi mới xoá cả bìa”).
