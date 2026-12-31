# feynman-first-principles

Một skill cho Claude, biến tài liệu có sẵn thành buổi học theo **Feynman Technique** và **First Principles**: giảng từng khái niệm bằng ví dụ đời thường sao cho trẻ 5 tuổi cũng hiểu, rồi đào câu hỏi "vì sao" đến sự thật gốc.

![Ảnh minh hoạ khái niệm gói tin do skill tạo](examples/03-goi-tin.png)

*Ảnh do skill tạo cho khái niệm "gói tin": cắt bức tranh, gửi bằng ba phong bì đánh số đi ba đường, người nhận ghép lại theo số.*

## Skill làm gì

Bạn đưa một tài liệu (PDF, Word, ghi chú, transcript, bài giảng). Skill dẫn bạn qua bảy bước:

| Bước | Việc |
|---|---|
| 0. Nạp dữ liệu | Đọc tài liệu. Tài liệu không có thì nói là không có, không bịa. |
| 1. Vẽ cây kiến thức | Xếp khái niệm thành thân, cành, lá và thứ tự học. |
| 2. Giảng kiểu 5 tuổi | Câu ngắn, không thuật ngữ, ví dụ đời thường, bảng "cái gì ứng với cái gì", và ví dụ sai ở đâu. |
| 3. Vẽ ảnh minh hoạ | Mỗi khái niệm một ảnh, vẽ bằng `agy` (Nano Banana). |
| 4. Bạn giảng lại | Claude đóng vai đứa trẻ, chỉ hỏi "vì sao", rồi chấm theo năm tiêu chí. |
| 5. Đào đến gốc | Nêu giả định, hỏi "vì sao" đến khi chạm định nghĩa, quy ước, định luật hoặc số liệu, rồi dựng lại từ gốc lên. |
| 6. Kiểm tra và lưu | Tóm tắt một mặt giấy, câu hỏi tự kiểm tra, lịch ôn 1, 3, 7, 21 ngày, và kịch bản video nếu bạn cần. |

Hai chế độ:

- **Tôi giảng lại** (mặc định): chạy đủ bảy bước. Bạn là người giảng, vì lợi ích của phương pháp nằm ở việc tự nhớ lại và tự giải thích.
- **Giảng cho tôi**: bỏ bước 4 và 5, dành cho người mới hoàn toàn.

## Cài đặt

**Cách 1, dùng file đóng gói.** Tải [`feynman-first-principles.skill`](feynman-first-principles.skill) rồi tải lên ở nơi bạn quản lý skill trong Claude.

**Cách 2, dùng với Claude Code.** Chép thư mục `feynman-first-principles/` vào thư mục skill của bạn:

```
git clone https://github.com/donamvn/feynman-first-principles-skill.git
```

Sau đó chép `feynman-first-principles-skill/feynman-first-principles` vào `~/.claude/skills/` (dùng cho mọi dự án) hoặc `.claude/skills/` trong một dự án.

## Cách dùng

Nói với Claude bằng lời thường, ví dụ:

- "Giúp tôi hiểu file `chuong-3.pdf`, tôi mới hoàn toàn về chủ đề này."
- "Tôi giảng lại phần DNS, bạn chấm giúp tôi."
- "Vì sao lại như vậy? Giúp tôi đào đến tận gốc, dựa trên tài liệu."
- "Làm thẻ khái niệm kèm ảnh minh hoạ cho ba khái niệm này."
- "Viết kịch bản video ngắn giải thích khái niệm này cho học sinh cấp hai."

Kết quả được lưu vào `hoc/<ten-chu-de>/` trong thư mục hiện tại: cây kiến thức, thẻ khái niệm, ảnh, kịch bản video và file tiến độ.

## Yêu cầu

- Claude có hỗ trợ skill.
- **Vẽ ảnh là phần tuỳ chọn** và cần lệnh `agy` (Antigravity CLI) đã đăng nhập, trên Windows có PowerShell. Mỗi ảnh tốn hạn mức tài khoản agy của bạn, nên skill hỏi trước khi vẽ. Máy không có `agy` thì skill bỏ bước ảnh và vẫn chạy các bước còn lại.

## Ví dụ ảnh

| Địa chỉ IP | DNS |
|---|---|
| ![Người đưa thư tìm đúng số nhà](examples/01-dia-chi-ip.png) | ![Bé hỏi mẹ số nhà của bạn](examples/02-dns.png) |

Quy tắc vẽ: ảnh là một cảnh đang diễn ra của ví dụ đời thường, mọi thứ trong ảnh phải thuộc về ví dụ đó, không có vật trang trí và không có số liệu ngoài tài liệu.

## Kết quả thử nghiệm

Skill được thử trên năm tình huống với một tài liệu mẫu về mạng máy tính, so với Claude không dùng skill:

| Tình huống | Có skill | Không skill |
|---|---|---|
| Giảng cho người mới | 7/7 | 2/7 |
| Người học giảng lại có lỗi | 6/6 | 1/6 |
| Câu hỏi vượt ngoài tài liệu | 6/6 | 4/6 |
| Bộ ảnh minh hoạ | 13/13 | 6/13 |
| Kịch bản video | 7/8 | 2/8 |

Cần đọc các con số này cùng với giới hạn của chúng:

- Mỗi tình huống chỉ chạy một lần, trên một tài liệu mẫu duy nhất.
- Tiêu chí chấm do chính người viết skill đặt ra và được một mô hình chấm.
- Các lượt thử không có người học thật trả lời, nên phần hỏi đáp nhiều lượt (bước 4 và 5) chưa được kiểm tra đầy đủ.
- Vài chỉnh sửa nhỏ sau cùng của skill chưa được thử lại.

Năm tình huống thử nằm trong `feynman-first-principles/evals/`.

## Cấu trúc

```
feynman-first-principles/
├── SKILL.md                  quy trình bảy bước
├── references/
│   ├── vi-du-doi-thuong.md   chọn ví dụ, bảng ánh xạ, chỗ ví dụ gãy
│   ├── minh-hoa.md           viết mô tả ảnh, phong cách chung, kiểm tra ảnh
│   ├── dong-vai-tre-con.md   cách hỏi và thang chấm
│   ├── dao-den-goc.md        thang "vì sao" và bốn loại sự thật gốc
│   ├── kich-ban-video.md     mạch sáu cảnh
│   └── bang-chung.md         nguồn nghiên cứu
├── scripts/tao_anh.ps1       gọi agy vẽ ảnh
├── assets/                   mẫu thẻ, tiến độ, kịch bản video
└── evals/                    năm tình huống thử
```

## Dựa trên đâu

Skill kết hợp Feynman Technique (giảng đơn giản để lộ chỗ hổng), cách suy luận từ gốc mà Elon Musk hay nhắc đến, và một số kết quả của khoa học học tập: học bằng cách dạy, tự nhớ lại, ôn cách quãng, và nguyên tắc bỏ chi tiết thừa trong hình minh hoạ của Mayer. Nguồn và giới hạn của từng điểm được ghi trong [`references/bang-chung.md`](feynman-first-principles/references/bang-chung.md).

## Đóng góp

Bạn sửa file trong `feynman-first-principles/`, chạy lại các tình huống trong `evals/` để chắc không làm hỏng gì, rồi mở pull request. Góp ý và báo lỗi xin gửi qua mục Issues.

## Giấy phép

[MIT](LICENSE)
