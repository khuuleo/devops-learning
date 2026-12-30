# Kịch bản demo · Nhập môn 3 · Máy đang chạy bao nhiêu chương trình?

Slide 8 của `03 - Nhập môn 3 - Hệ điều hành và Linux cho người mới.html`. Khoảng 8 phút. Không cần cài gì.

## Mục tiêu
Học viên thấy **hệ điều hành** (người quản lý) đang phục vụ hàng trăm chương trình cùng lúc, kể cả khi không ai bấm gì.

## Chuẩn bị
- Máy người dạy (Mac) mở **Activity Monitor**. Máy Linux: **System Monitor → Processes**.

## Các bước
1. Kéo xuống cuối danh sách: **hàng trăm dòng**. “Anh mở mấy app? Vậy những dòng còn lại là gì?” → việc của hệ điều hành.
2. Gõ **kernel_task** vào ô tìm kiếm (Linux: tìm **systemd**): chính là phần lõi của hệ điều hành.
3. Mở **Zalo** hoặc **Excel** → có thêm dòng mới: người quản lý vừa cấp chỗ trên mặt bàn (RAM) cho nó.
4. Mở **Calculator**, bấm **⌥ ⌘ Esc** → chọn Calculator → **Force Quit**: người quản lý dừng app theo yêu cầu (cách xử lý khi app bị treo).

## Câu chốt
“Server Linux cũng có một người quản lý như vậy. DevOps học cách **ra lệnh cho người quản lý đó bằng chữ** (Nhập môn 5, Bài 03).”

## Lưu ý an toàn
Chỉ Force Quit **Calculator** hoặc app không có dữ liệu đang làm dở.
