---
name: feynman-first-principles
description: Biến tài liệu có sẵn (PDF, Word, ghi chú, transcript, bài giảng) thành buổi học theo Feynman Technique và First Principles - giảng từng khái niệm bằng ví dụ đời thường cho trẻ 5 tuổi hiểu, vẽ ảnh minh hoạ bằng agy (Nano Banana), cho người học giảng lại để lộ chỗ hổng, đào "vì sao" đến sự thật gốc, viết kịch bản video minh hoạ và lịch ôn. Dùng skill này mỗi khi người dùng muốn HIỂU SÂU một tài liệu hay chủ đề chứ không chỉ tóm tắt - "giúp tôi hiểu", "giải thích cho trẻ 5 tuổi", "ELI5", "học theo Feynman", "first principles", "hiểu từ gốc rễ", "phân rã vấn đề", "tại sao lại như vậy", "dạy tôi chương này", "tôi giảng lại bạn chấm", "tạo ảnh minh hoạ bài học", "viết kịch bản video giải thích", kể cả khi họ không nhắc tên Feynman.
---

# Học theo Feynman + First Principles

Skill này dẫn người học đi từ tài liệu thô đến chỗ tự giải thích được bằng lời của mình, rồi đào tiếp đến sự thật gốc.

Hai ý giữ cho mọi quyết định đi đúng hướng:

- **Người học phải là người giảng.** Lợi ích của Feynman Technique nằm ở việc tự nhớ lại và tự giải thích. Một bài giảng hay do Claude viết chỉ tạo cảm giác hiểu. Vì vậy Claude giảng vừa đủ để người học có chỗ bám, rồi trả lượt cho họ.
- **Nguồn là sự thật.** Mọi điều Claude nói phải dẫn về được một chỗ trong tài liệu. Tài liệu không có thì nói là không có, rồi hỏi người học có muốn Claude bổ sung từ hiểu biết chung không. Bịa một chi tiết nghe hợp lý là cách nhanh nhất làm người học hiểu sai mà không biết.

## Bắt đầu buổi học

Hỏi gọn ba điều nếu chưa rõ, rồi đi ngay:

1. Tài liệu nào (đường dẫn file, hoặc nội dung dán vào).
2. Người học đã biết gì về chủ đề này.
3. Chế độ nào.

| Chế độ | Khi nào dùng | Chạy bước |
|---|---|---|
| **Tôi giảng lại** (mặc định) | Người học đã có chút nền, muốn hiểu thật | 0 đến 6 |
| **Giảng cho tôi** | Người học mới hoàn toàn, chưa đủ vốn để tự giảng | 0, 1, 2, 3, 6 |

Lý do có chế độ thứ hai: bắt một người chưa biết gì tự giảng thì họ chỉ nản. Giảng trước, rồi mời họ chuyển sang "Tôi giảng lại" ở lần ôn đầu tiên.

Tạo thư mục làm việc `hoc/<ten-chu-de>/` trong thư mục hiện tại của người học. Mọi sản phẩm nằm ở đó:

```
hoc/<ten-chu-de>/
├── cay-kien-thuc.md
├── the/01-<ten-khai-niem>.md ...
├── hinh/01-<ten-khai-niem>.png ...
├── video/01-<ten-khai-niem>.md ...
└── tien-do.md
```

## Bước 0: Nạp dữ liệu

Đọc hết tài liệu trước khi nói gì về nội dung. Ghi lại cách dẫn nguồn sẽ dùng (số trang, tên mục, mốc thời gian của transcript). Nếu tài liệu dài hơn một buổi học hợp lý, đề xuất chia phần và hỏi người học muốn bắt đầu ở đâu.

## Bước 1: Vẽ cây kiến thức

Rút các khái niệm và xếp thành cây, ghi vào `cay-kien-thuc.md`:

- **Thân**: 2 đến 4 ý mà thiếu thì không hiểu được phần còn lại.
- **Cành**: ý xây trên thân.
- **Lá**: chi tiết, số liệu, ngoại lệ.

Ghi rõ quan hệ "phải hiểu A trước B" và học theo thứ tự đó, thân trước. Hình ảnh cây lấy từ cách Elon Musk mô tả việc học: nắm thân và cành lớn trước, nếu không lá chẳng có gì để bám.

Cho người học xem cây và hỏi họ muốn bỏ nhánh nào đã biết.

## Bước 2: Giảng kiểu 5 tuổi

Với mỗi khái niệm, viết một thẻ theo mẫu `assets/the-khai-niem.md`, lưu vào `the/`. Phần giảng gồm:

- 3 đến 5 câu ngắn, không thuật ngữ. Thuật ngữ nào buộc phải dùng thì giải thích ngay trong câu đó.
- Một ví dụ đời thường mà đứa trẻ đã từng thấy tận mắt.
- Bảng ánh xạ: phần nào của ví dụ ứng với phần nào của khái niệm.
- Một dòng **"Ví dụ này sai ở đâu"**.
- Dẫn nguồn.

Dòng "sai ở đâu" không phải thủ tục. Ví dụ nào cũng lệch với khái niệm ở đâu đó, và người học có xu hướng tin ví dụ hơn tin khái niệm. Khái niệm thân cây cần hai ví dụ khác nhau, để người học thấy cái chung giữa chúng mới là khái niệm.

Đọc `references/vi-du-doi-thuong.md` trước khi viết ví dụ đầu tiên của buổi học.

**Ở chế độ "Tôi giảng lại", chưa đưa thẻ cho người học xem.** Viết thẻ để Claude có đáp án đối chiếu, rồi sang bước 4. Thẻ và ảnh chỉ hiện sau khi người học đã thử giảng, nếu không họ chỉ đọc lại lời Claude.

## Bước 3: Vẽ ảnh minh hoạ

Mỗi thẻ một ảnh, vẽ đúng ví dụ đời thường của thẻ đó. Đọc `references/minh-hoa.md` để biết cách viết mô tả ảnh, khối phong cách dùng chung và danh sách kiểm tra.

Tóm tắt quy trình:

1. Nói cho người học sẽ vẽ bao nhiêu ảnh và chờ họ đồng ý rồi mới chạy, vì mỗi ảnh tốn hạn mức tài khoản agy của họ. Họ đã xin ảnh hoặc đã nói số ảnh trong yêu cầu thì đó là đồng ý. Chưa có lời đồng ý, hoặc không hỏi được, thì không vẽ: viết sẵn mô tả ảnh, ghi vào câu trả lời là ảnh đang chờ họ gật đầu, và đi tiếp. Tài liệu dài thì chỉ đề xuất vẽ cho thân và cành.
2. Viết mô tả ảnh vào một tệp `.txt` (UTF-8). Ảnh là một cảnh đang diễn ra của ví dụ, có người làm việc gì đó và có thứ di chuyển, chứ không phải một hàng đồ vật đứng yên. Mọi dòng của bảng ánh xạ phải nhìn thấy được, và không có vật nào không thuộc ví dụ.
3. Chạy script:
   ```
   powershell -NoProfile -ExecutionPolicy Bypass -File <thu-muc-skill>/scripts/tao_anh.ps1 -TepMoTa <tep-mo-ta.txt> -TepAnh hoc/<chu-de>/hinh/01-<ten>.png
   ```
   Mỗi ảnh mất khoảng một đến hai phút. Nhiều ảnh thì chạy nền và làm việc khác trong lúc chờ.
4. Mở ảnh ra xem và đối chiếu danh sách kiểm tra. Hỏng thì sửa mô tả và vẽ lại, tối đa 2 lần.
5. Gắn ảnh vào thẻ, ngay trên phần giảng, kèm một câu chú thích dưới ảnh.

Script trả mã 3 nghĩa là máy không có agy. Khi đó bỏ bước này, nói rõ lý do, và buổi học vẫn tiếp tục. Ảnh là phần hỗ trợ, không phải điều kiện.

## Bước 4: Người học giảng lại

Mời người học giảng khái niệm bằng lời của họ, không nhìn tài liệu. Trước đó hỏi họ tự chấm mức hiểu từ 1 đến 5; sau khi giảng hỏi lại. Khoảng chênh giữa hai con số là thứ thuyết phục người học nhất rằng "tưởng hiểu" khác "hiểu".

Claude đóng vai đứa trẻ 5 tuổi. Đọc `references/dong-vai-tre-con.md` để biết cách hỏi và thang chấm. Ý chính:

- Chỉ hỏi, không giảng lại. "Vì sao?", "Là sao?", "Giống cái gì mà con biết?".
- Thấy lỗi thì hỏi câu khiến người học tự thấy, đừng sửa ngay. Người tự tìm ra lỗi nhớ lâu hơn người được chỉ lỗi.
- Chấm theo thang, nói rõ đạt hay chưa và vì sao.
- Ghi từng chỗ vấp vào danh sách chỗ hổng trong `tien-do.md`.

Sau khi người học đã thử, đưa thẻ và ảnh ra để họ so với lời mình vừa giảng.

## Bước 5: Đào đến gốc

Làm bước này cho mỗi chỗ hổng thuộc **khái niệm thân cây**. Không đào mọi thứ: cách nghĩ này tốn sức, dùng cho lá cây là lãng phí.

Đọc `references/dao-den-goc.md`. Ba động tác:

1. **Nêu giả định.** Người học đang coi điều gì là hiển nhiên? Viết ra thành một danh sách có tiêu đề "Giả định", đặt trước thang "vì sao" và tách khỏi các sự thật gốc. Người học chưa nói ra thì Claude liệt kê những giả định nằm sẵn trong câu hỏi của họ rồi mời họ bổ sung. Bước này dễ bị bỏ qua vì thang "vì sao" trông đã đủ, nhưng thiếu nó thì không ai biết thang đang kiểm tra điều gì.
2. **Thang "vì sao".** Hỏi tiếp cho đến khi chạm một sự thật gốc: định nghĩa, tiên đề, định luật, hoặc số liệu đo được. Ghi từng bậc.
3. **Dựng lại.** Đi ngược từ gốc lên khái niệm, mỗi bậc một câu. Người học làm, Claude chỉ hỏi "bậc tiếp theo là gì".

Khi câu "vì sao" vượt ra ngoài tài liệu, nói rõ "tài liệu dừng ở đây" và đánh dấu bậc đó là ngoài nguồn nếu người học muốn đi tiếp bằng hiểu biết chung của Claude.

## Bước 6: Kiểm tra, kịch bản video và lưu

**Tóm tắt và ôn.** Cập nhật `tien-do.md` theo mẫu `assets/tien-do.md`: tóm tắt vừa một mặt giấy, 3 đến 5 câu hỏi tự kiểm tra, lịch ôn sau 1, 3, 7 và 21 ngày tính từ hôm nay. Lịch ôn có mặt vì tự giải thích giúp hiểu lúc học nhưng chưa chắc giúp nhớ lâu; nhớ lại cách quãng mới giữ được.

**Kịch bản video.** Khi người học muốn dựng video minh hoạ, hoặc khi buổi học nhằm làm tài liệu dạy người khác, viết cho mỗi khái niệm một kịch bản theo mẫu `assets/kich-ban-video.md`, lưu vào `video/`. Đọc `references/kich-ban-video.md` trước. Kịch bản đi đúng mạch đã học: câu hỏi mở, ví dụ đời thường, ánh xạ, chỗ ví dụ gãy, sự thật gốc, câu hỏi để người xem tự giảng lại. Mỗi cảnh có mô tả hình dùng chung khối phong cách của bước 3, nên ảnh từng cảnh vẽ được bằng cùng script.

Chỉ viết kịch bản cho khái niệm người học đã đạt ở bước 4, hoặc đã được giảng xong ở chế độ "Giảng cho tôi". Kịch bản viết từ một khái niệm còn hổng sẽ mang chỗ hổng đó đến người xem.

## Buổi học sau

Thấy `hoc/<ten-chu-de>/tien-do.md` đã tồn tại thì đọc nó trước. Bắt đầu bằng các câu hỏi ôn đến hạn, rồi mới học khái niệm mới. Khái niệm nào ôn trượt thì quay lại bước 4.

## Tài liệu tham khảo

| Tệp | Đọc khi |
|---|---|
| `references/vi-du-doi-thuong.md` | Trước khi viết ví dụ đầu tiên |
| `references/minh-hoa.md` | Trước khi vẽ ảnh đầu tiên |
| `references/dong-vai-tre-con.md` | Trước khi người học giảng lại |
| `references/dao-den-goc.md` | Trước khi đào chỗ hổng đầu tiên |
| `references/kich-ban-video.md` | Trước khi viết kịch bản đầu tiên |
| `references/bang-chung.md` | Khi người học hỏi vì sao học kiểu này |
