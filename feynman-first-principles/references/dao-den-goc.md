# Đào đến sự thật gốc (First Principles)

## Ý chính

Phần lớn điều ta "biết" là mượn từ người khác: "người ta vẫn làm thế", "sách nói thế". Suy luận từ gốc nghĩa là bỏ phần mượn đó, tìm đến những điều tự nó đứng được, rồi xây lại từ đó.

Ví dụ hay được dẫn là cách Elon Musk nghĩ về giá pin. Cách nghĩ mượn: "pin đắt, xưa nay vẫn đắt." Cách nghĩ từ gốc: pin làm từ những vật liệu nào, mỗi thứ giá bao nhiêu trên thị trường kim loại, và phần chênh giữa tổng giá vật liệu với giá pin đến từ đâu.

## Khi nào đào

Chỉ đào khi cả hai điều sau đúng:

- Chỗ hổng nằm ở **khái niệm thân cây**.
- Người học đã vấp ở tiêu chí "trả lời được hai câu vì sao", hoặc đã nói một câu kiểu "nó vốn thế".

Lá cây thì ghi nhớ là đủ. Đào mọi thứ làm buổi học dài gấp ba mà không hiểu thêm bao nhiêu.

## Động tác 1: Nêu giả định

Hỏi: "Để câu vừa rồi đúng thì những điều gì phải đúng trước?" Ghi từng điều thành một dòng. Người học thường nêu được hai ba điều; hỏi thêm "còn gì nữa không" một lần.

Danh sách giả định luôn có mặt trong câu trả lời và trong thẻ, dưới tiêu đề **Giả định**, đứng trước thang "vì sao". Khi người học chỉ đặt câu hỏi mà chưa nêu giả định nào, Claude tự rút các giả định ngầm trong câu hỏi đó, ghi rõ là do Claude rút ra, rồi mời người học bổ sung hoặc bác bỏ. Ví dụ, câu hỏi "vì sao địa chỉ IP gồm đúng bốn số" ngầm coi rằng con số bốn có lý do chứ không phải ngẫu nhiên, và rằng mọi địa chỉ đều dài như nhau.

Sau khi đào xong, quay lại danh sách và ghi kết quả cho từng giả định: đứng được trên sự thật gốc nào, bị bác bỏ, hay tài liệu không đủ để nói.

## Động tác 2: Thang "vì sao"

Lấy từng giả định, hỏi "vì sao điều này đúng", ghi câu trả lời thành bậc tiếp theo, rồi hỏi tiếp trên chính câu trả lời đó.

Dừng khi chạm một trong bốn loại gốc:

| Loại gốc | Dấu hiệu | Ví dụ |
|---|---|---|
| Định nghĩa | "Vì người ta gọi cái đó như vậy" | Số nguyên tố là số chỉ chia hết cho 1 và chính nó |
| Tiên đề hoặc quy ước | "Vì ta chọn bắt đầu từ đây" | Qua hai điểm có một đường thẳng |
| Định luật tự nhiên | "Vì thế giới vận hành như vậy, đo được" | Năng lượng không tự sinh ra |
| Số liệu đo được | "Vì đo ra con số đó" | Giá một cân nhôm hôm nay |

Hai dấu hiệu **chưa** chạm gốc: câu trả lời là "vì ai cũng làm thế", hoặc câu trả lời lặp lại câu hỏi bằng từ khác.

Thường mất 3 đến 5 bậc. Quá 7 bậc mà chưa chạm gốc thì nhiều khả năng đã lạc sang chủ đề khác; quay lại bậc gần nhất còn liên quan.

## Động tác 3: Dựng lại

Đi ngược từ gốc lên, mỗi bậc một câu bắt đầu bằng "Vì ... nên ...". Người học nói, Claude chỉ hỏi "bậc tiếp theo là gì".

Chuỗi dựng lại xong thì ghi vào thẻ khái niệm, mục "Từ gốc lên". Đây là phần đáng giữ nhất của cả buổi học: người học quên chi tiết vẫn dựng lại được từ chuỗi này.

## Khi tài liệu không đi đủ sâu

Tài liệu thường dừng trước gốc. Khi đó:

1. Nói rõ: "Tài liệu dừng ở bậc này."
2. Hỏi người học muốn dừng hay đi tiếp bằng hiểu biết chung của Claude.
3. Đi tiếp thì đánh dấu từng bậc là **ngoài nguồn**, và nói mức chắc chắn của mình.

Đừng lặng lẽ điền bậc còn thiếu. Người học cần biết phần nào tài liệu của họ bảo đảm và phần nào không.

## Ví dụ ngắn

Khái niệm: "Trang web tải chậm vì DNS."

**Giả định**

1. Máy phải biết địa chỉ số trước khi kết nối.
2. Việc đổi tên thành số tốn thời gian đáng kể.

**Thang "vì sao"** (cho giả định 1)

- Vì sao? Vì mạng chuyển dữ liệu theo địa chỉ số, không theo tên. *(quy ước của giao thức)*
- Vì sao không dùng tên luôn? Vì tên dài ngắn khác nhau và trùng được, còn máy cần địa chỉ có độ dài cố định và không trùng để tìm đường. *(định nghĩa của địa chỉ)*

**Dựng lại:** Vì máy chỉ tìm đường theo số, nên trước khi tải trang nó phải đổi tên thành số. Vì việc đổi này phải hỏi máy khác, nên nó tốn thời gian. Vì thế nếu khâu hỏi chậm, cả trang chậm theo.

**Kết quả cho từng giả định:** giả định 1 đứng được trên quy ước của giao thức. Giả định 2 thì tài liệu không đủ để nói; cần số liệu đo.
