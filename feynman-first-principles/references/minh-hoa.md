# Vẽ ảnh minh hoạ bằng agy + Nano Banana

## Sinh động mà không thừa

Ảnh tốt là một **cảnh đang diễn ra**: có người làm việc gì đó, có thứ đang di chuyển, nhìn vào là kể lại được chuyện. Ảnh kém là một hàng đồ vật đứng yên nối bằng mũi tên, phải đọc nhãn mới biết đó là gì.

Hai thứ dễ bị nhầm với nhau:

- **Hành động của ví dụ là nội dung.** Các phong bì đi theo những con đường khác nhau, đứa trẻ hỏi và cuốn danh bạ trả lời, người đưa thư dò số nhà: đây chính là điều khái niệm muốn nói, nên phải vẽ ra. Nét mặt, tư thế và chuyển động của nhân vật trong ví dụ cũng thuộc phần này.
- **Vật không thuộc ví dụ là chi tiết thừa.** Chậu cây, đám mây, toà nhà phía xa, hoa văn nền. Nghiên cứu về học qua hình và chữ (Mayer) cho thấy loại chi tiết này làm học kém đi dù nó làm ảnh bắt mắt hơn.

Quy tắc gốc: **mọi thứ trong ảnh phải thuộc về ví dụ đời thường của thẻ, và ảnh phải cho thấy ví dụ đó đang xảy ra.** Cách thử: che hết nhãn đi, một người chưa đọc thẻ vẫn nói được từng vật là gì và chuyện gì đang diễn ra.

Bài học từ các lần vẽ thử: khi quy tắc chỉ nói "không vật thừa", ảnh ra sạch nhưng khô, phong bì thành hình chữ nhật trơn và điện thoại không có số. Vì vậy mô tả phải nói rõ vật trông ra sao và đang làm gì, không chỉ gọi tên vật.

## Mô tả ảnh

Viết bằng tiếng Anh (model vẽ theo sát hơn), riêng nhãn thì giữ nguyên chữ sẽ hiện trong ảnh. Lưu thành tệp `.txt` UTF-8. Không dùng dấu nháy kép trong mô tả.

Khung mô tả:

```
Concept being taught: <khái niệm, một câu>.
Life analogy: <ví dụ đời thường, một đến hai câu>.

What is happening: <một đến hai câu kể hành động của cảnh, ai làm gì, cái gì di chuyển đi đâu>.

Scene, left to right, only these <N> things:
1. <vật hoặc nhân vật 1>. Looks like: <hình dáng để nhận ra ngay, không cần nhãn>. Doing: <đang làm gì, hoặc "still">. Visible on it: <chi tiết phải nhìn thấy trên vật>. Label under it: <nhãn>
2. <vật 2>. Looks like: <...>. Doing: <...>. Visible on it: <...>. Label under it: <nhãn>
3. <vật 3>. Looks like: <...>. Doing: <...>. Visible on it: <...>. Label under it: <nhãn>

Movement: <mũi tên hoặc đường đi cho thấy cái gì đi từ đâu đến đâu>

<khối nhãn, xem mục Chữ trong ảnh>

<khối phong cách>
```

**Mọi dòng của bảng ánh xạ phải nhìn thấy được trong ảnh.** Trước khi viết mô tả, đi qua bảng từng dòng và tự hỏi dòng này hiện ra ở đâu. Một dòng có thể là một vật riêng, hoặc một chi tiết ghi trên vật; chi tiết thì đưa vào phần `Visible on it`. Ví dụ, bảng của gói tin có ba dòng cho thứ ghi trên phong bì (nơi gửi, nơi nhận, số thứ tự), nên mô tả phải viết `Visible on it: a sender line, a receiver line, and a big number`. Chỉ viết "phong bì đánh số" thì hai dòng kia biến mất khỏi ảnh, và người học nhìn ảnh sẽ hiểu thiếu.

Ví dụ cho ảnh gói tin, phần `Looks like` và `Doing` của phong bì: `Looks like: a classic paper envelope with a triangular flap, a corner of the picture piece sticking out. Doing: three envelopes travelling along three different curved roads, arriving out of order`. So với "ba phong bì đánh số", mô tả này cho ra một cảnh kể được chuyện.

Dòng nào không vẽ được mà không làm rối ảnh thì nói rõ trong chú thích dưới ảnh rằng ảnh không thể hiện phần đó.

## Khối phong cách dùng chung

Chép nguyên vào cuối mọi mô tả, để cả bộ ảnh trông cùng một kiểu:

```
Style: flat cartoon illustration, thick dark outlines, pure white background,
at most 4 bright colors (blue, yellow, coral, green), rounded friendly shapes,
no shading or gradients, landscape 16:9. Lively and playful: characters have
expressive faces and active poses, objects are drawn in their most
recognizable everyday form. Nothing in the picture that is not part of the
story: no background scenery, no decorative objects, no extra text beyond the
short labels. Every arrow or path is the same: a thick solid green block
arrow with a dark outline.
```

Câu về mũi tên có mặt vì model tự đổi kiểu mũi tên giữa các ảnh nếu không được dặn, và mũi tên là thứ lặp lại ở mọi ảnh nên lệch là thấy ngay. Hướng và đường cong của mũi tên thì ghi ở phần `Movement` của từng ảnh.

Phong cách này được chọn vì ít chi tiết thừa nhất, model vẽ ổn định, và nền trắng in ra giấy hay chèn vào slide đều được. Người học muốn phong cách khác thì đổi khối này một lần và dùng bản mới cho cả bộ; đừng trộn hai phong cách trong một chủ đề.

## Bố cục

- 2 đến 4 vật hoặc nhân vật chính, xếp từ trái sang phải theo thứ tự việc xảy ra. Một vật lặp lại nhiều lần (ba phong bì, hai ngôi nhà) tính là một.
- Mũi tên chỉ đường đi của thứ đang di chuyển, không chỉ để nối các vật cho có. Đường đi có thể cong hoặc tách nhánh nếu đó là điều khái niệm muốn nói.
- Khái niệm có hơn 4 phần thì tách thành hai ảnh.
- Quan hệ không phải chuỗi (so sánh, bao chứa, vòng lặp) thì nói rõ bố cục trong mô tả: `two panels side by side`, `one large circle containing three small ones`, `four objects in a loop`.

## Giữ nhân vật giống nhau giữa các ảnh

Khối phong cách giữ được nét vẽ và bảng màu, nhưng không giữ được nhân vật: hai lần vẽ cùng một mô tả "a child holding a phone" ra hai đứa trẻ khác màu tóc và màu da. Khi một nhân vật hay đồ vật xuất hiện ở nhiều ảnh (nhất là các cảnh của cùng một video), mô tả nó cụ thể và chép nguyên câu đó vào mọi ảnh, ví dụ `a child with short black hair, blue t-shirt and coral shorts`.

## Chữ trong ảnh

Nhãn tiếng Việt có dấu vẽ được: lần thử với ba nhãn "Tên", "Danh bạ", "Số nhà" ra đúng cả ba. Đó mới là một lần thử với nhãn ngắn, nên vẫn kiểm tra dấu ở mỗi ảnh.

Viết nhãn có dấu ngay trong mô tả và thêm câu này sau danh sách vật:

```
The labels must be spelled exactly as written above, including every Vietnamese accent mark.
```

Nhãn đặt sát đúng thứ nó gọi tên. Nhãn "Số nhà" phải nằm cạnh biển số chứ không nằm dưới cả dãy nhà, nếu không người xem gắn nhầm tên cho vật. Khi thứ được gọi tên là một chi tiết nhỏ, ghi vị trí nhãn trong mô tả (`Label next to the number plate`) thay cho `Label under it`.

Nhãn chỉ 1 đến 3 từ. Câu giải thích không nằm trong ảnh mà đặt ngay dưới ảnh trong thẻ, vì model vẽ hay sai chữ khi câu dài.

## Chạy script

```
powershell -NoProfile -ExecutionPolicy Bypass -File <thu-muc-skill>/scripts/tao_anh.ps1 -TepMoTa <tep-mo-ta.txt> -TepAnh <thu-muc-hoc>/hinh/01-<ten>.png
```

Script gọi agy, tìm ảnh mới trong kho của agy rồi tự chép về. Nó thử chế độ ít quyền (`accept-edits`) trước, chỉ chuyển sang `auto` khi lần đầu không ra ảnh.

| Mã thoát | Nghĩa | Làm gì |
|---|---|---|
| 0 | Đã lưu ảnh | Mở ảnh ra kiểm tra |
| 2 | agy chạy nhưng không có ảnh | Đọc phần trả lời của agy trong kết quả, thử lại một lần |
| 3 | Máy không có agy | Bỏ bước vẽ ảnh, báo cho người học |

Nếu agy báo chưa đăng nhập, nhờ người học tự chạy `agy login`. Không đăng nhập thay họ.

## Kiểm tra ảnh

Mở ảnh bằng công cụ đọc file rồi đối chiếu:

1. Đi qua bảng ánh xạ từng dòng: dòng nào cũng chỉ ra được trong ảnh, kể cả chi tiết ghi trên vật.
2. Không có vật nào không thuộc ví dụ đời thường của thẻ.
3. Che nhãn đi vẫn nhận ra từng vật là gì.
4. Nhìn ảnh kể lại được chuyện đang xảy ra, không chỉ liệt kê được đồ vật.
5. Không có con số, địa chỉ hay chữ nào mà tài liệu nguồn không có.
6. Mũi tên đúng chiều, đúng số lượng, và cùng kiểu với các ảnh trước.
7. Nhãn đúng chính tả, đủ dấu.
8. Cùng phong cách với các ảnh trước của chủ đề. Mở ảnh trước đó ra đặt cạnh để so, đừng so bằng trí nhớ.

Điều 1 và điều 2 bắt hai lỗi ngược nhau: ảnh thiếu thì người học hiểu thiếu, ảnh thừa thì người học nhìn sai chỗ. Điều 3 và điều 4 bắt ảnh khô: đủ vật, đúng nhãn, nhưng không ai nhìn mà hiểu.

Hỏng điều nào thì sửa đúng chỗ đó trong mô tả và vẽ lại. Sau 2 lần vẫn hỏng: nếu chỉ hỏng chữ thì vẽ bản không chữ; hỏng thứ khác thì giữ thẻ không ảnh và ghi vào `tien-do.md`.

## Ảnh cho cảnh video

Ảnh của từng cảnh trong kịch bản video dùng cùng khung mô tả và cùng khối phong cách. Đặt tên `hinh/video-<so-khai-niem>-<so-canh>.png`. Chỉ vẽ khi người học đã duyệt kịch bản, vì mỗi video cần nhiều ảnh.
