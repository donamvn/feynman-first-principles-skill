# Viết kịch bản video minh hoạ

Kịch bản là bản chỉ dẫn để người khác (hoặc một công cụ) dựng video: mỗi cảnh nói rõ nhìn thấy gì, nghe thấy gì, chữ nào hiện lên và cái gì chuyển động. Skill này chỉ viết kịch bản và, nếu được yêu cầu, vẽ ảnh cho từng cảnh. Nó không dựng video.

## Mỗi khái niệm một video ngắn

Một video một khái niệm, dài 60 đến 90 giây. Video dài hơn nên tách đôi: người xem hiểu tốt hơn khi nội dung chia thành đoạn ngắn mà họ tự bấm đi tiếp.

Tốc độ đọc tiếng Việt thoải mái là khoảng 2,5 đến 3 từ mỗi giây. Một cảnh 10 giây chứa được 25 đến 30 từ lời đọc. Đếm từ trước khi ghi thời lượng.

## Mạch sáu cảnh

Mạch này đi đúng con đường người học đã đi trong buổi học:

| Cảnh | Việc của cảnh | Thời lượng gợi ý |
|---|---|---|
| 1. Câu hỏi mở | Một câu hỏi đời thường khiến người xem tò mò | 5 đến 8 giây |
| 2. Ví dụ đời thường | Kể cảnh quen thuộc, chưa nhắc tên khái niệm | 12 đến 18 giây |
| 3. Ánh xạ | Từng vật trong ví dụ biến thành phần tương ứng của khái niệm | 15 đến 20 giây |
| 4. Chỗ ví dụ gãy | Nói thẳng ví dụ sai ở đâu | 8 đến 12 giây |
| 5. Sự thật gốc | Một câu "vì ... nên ..." từ chuỗi dựng lại | 10 đến 15 giây |
| 6. Đến lượt bạn | Mời người xem tự giảng lại, dừng hình vài giây | 5 đến 8 giây |

Cảnh 6 có mặt vì cùng lý do với bước giảng lại: người xem chỉ nghe thì có cảm giác hiểu; phải tự nói ra mới biết mình hiểu đến đâu.

Khái niệm chưa đào đến gốc (lá cây, hoặc chế độ "Giảng cho tôi") thì bỏ cảnh 5.

## Quy tắc cho từng cảnh

- **Lời đọc mang nội dung, chữ trên màn hình chỉ là nhãn.** Người xem không đọc và nghe hai câu khác nhau cùng lúc được. Chữ trên màn hình tối đa 5 từ tại một thời điểm, và trùng với từ khoá trong lời đọc. Cảnh cần nhiều nhãn (như cảnh ánh xạ) thì cho từng nhãn hiện lần lượt và ghi rõ trong cột chuyển động là nhãn trước mờ đi khi nhãn sau hiện ra; để các nhãn dồn lại trên màn hình thì người xem lại phải đọc một danh sách.
- **Không viết lại nguyên lời đọc lên màn hình.** Phụ đề là việc của khâu dựng, không thuộc kịch bản.
- **Mỗi cảnh một ý.** Câu "và" thứ hai trong lời đọc thường là dấu hiệu cần tách cảnh.
- **Chuyển động phải chỉ vào thứ đang được nói.** Vật đang nói đến thì sáng lên, phóng to hoặc di chuyển; phần còn lại đứng yên. Chuyển động chỉ để cho đẹp làm người xem nhìn sai chỗ.
- **Giữ nguyên nhân vật và đồ vật** qua các cảnh. Cảnh 3 dùng lại đúng những vật của cảnh 2.
- **Lời đọc viết để nghe.** Câu ngắn, không ngoặc đơn, không viết tắt. Đọc to một lần; vấp ở đâu thì sửa ở đó.

## Mô tả hình của cảnh

Mỗi cảnh có một đoạn mô tả hình viết theo khung trong `minh-hoa.md`, kết thúc bằng cùng khối phong cách. Nhờ vậy ảnh từng cảnh vẽ được bằng `scripts/tao_anh.ps1` và cả video trông đồng nhất với các thẻ khái niệm.

Cảnh 2 thường dùng lại được ảnh đã vẽ cho thẻ khái niệm. Ghi tên file đó vào kịch bản thay vì vẽ lại.

## Trước khi giao kịch bản

Đối chiếu nhanh:

1. Tổng thời lượng các cảnh nằm trong 60 đến 90 giây.
2. Số từ lời đọc của mỗi cảnh khớp thời lượng của nó.
3. Mọi điều trong lời đọc có trong thẻ khái niệm; kịch bản không thêm kiến thức mới.
4. Cảnh 4 có mặt.
5. Không có thuật ngữ nào chưa được giải thích ở cảnh trước.

Lưu kịch bản vào `video/<so>-<ten-khai-niem>.md` theo mẫu `assets/kich-ban-video.md`. Hỏi người học có muốn vẽ ảnh cho các cảnh không, và nói rõ số ảnh sẽ vẽ.
