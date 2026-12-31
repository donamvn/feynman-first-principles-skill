# Trang web đến máy bạn như thế nào

*Tài liệu nhập môn mạng máy tính, bài 1.*

## 1. Địa chỉ IP

Mỗi máy nối vào Internet được gán một địa chỉ IP. Địa chỉ IP phiên bản 4 gồm bốn số, mỗi số từ 0 đến 255, viết cách nhau bằng dấu chấm, ví dụ 203.0.113.7. Mạng dùng địa chỉ này để biết dữ liệu cần đến máy nào. Hai máy trên Internet không được dùng chung một địa chỉ công khai tại cùng một thời điểm.

## 2. Tên miền và DNS

Con người khó nhớ dãy số, nên các trang web có tên miền, ví dụ example.com. Máy tính lại chỉ kết nối được bằng địa chỉ IP. Hệ thống tên miền, viết tắt là DNS, làm việc đổi tên miền thành địa chỉ IP. Khi bạn gõ một tên miền, máy bạn gửi câu hỏi đến một máy chủ DNS và nhận lại địa chỉ IP tương ứng. Máy bạn thường nhớ câu trả lời trong một khoảng thời gian để lần sau khỏi hỏi lại.

## 3. Gói tin

Dữ liệu không đi qua mạng thành một khối liền. Nó được cắt thành nhiều mảnh nhỏ gọi là gói tin. Mỗi gói tin mang theo địa chỉ IP nơi gửi, địa chỉ IP nơi nhận và số thứ tự của nó. Các gói tin của cùng một trang web có thể đi theo những đường khác nhau và đến nơi không đúng thứ tự. Máy nhận dùng số thứ tự để ghép chúng lại.

## 4. Bộ định tuyến

Giữa máy bạn và máy chủ của trang web có nhiều bộ định tuyến. Mỗi bộ định tuyến đọc địa chỉ nơi nhận trên gói tin rồi chuyển gói tin sang bộ định tuyến kế tiếp gần đích hơn. Không bộ định tuyến nào biết toàn bộ đường đi; mỗi cái chỉ biết bước tiếp theo.

## 5. Ghép lại và gửi lại

Nếu một gói tin bị mất dọc đường, máy nhận phát hiện vì thiếu một số thứ tự và yêu cầu gửi lại đúng gói đó. Khi đã đủ gói, máy nhận ghép chúng theo thứ tự và trình duyệt hiển thị trang web.
