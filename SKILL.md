---
name: hpe-edtech-retention-completion-opt
description: >-
  Kích hoạt khi: Nền tảng EdTech hoặc khóa học trực tuyến có tỷ lệ hoàn thành (Completion Rate) thấp dưới 15-20% hoặc học viên bỏ dở sau tuần đầu tiên. Phân tích phễu hành trình học tập (Learning Funnel), phát hiện điểm rơi rụng (Drop-off) và thiết kế các cơ chế thúc đẩy động lực (Gamification, Cohort-based, Nhắc học thông minh) để tăng tỷ lệ hoàn thành khóa học và tái đăng ký. Đầu ra: Báo cáo chẩn đoán phễu học tập (Learning Funnel Audit) xác định các điểm rơi rụng chính.
---

# Tối ưu tỷ lệ hoàn thành khóa học và duy trì học viên trên nền tảng EdTech

> **Nhóm chuyên môn:** Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục | **Repository:** `vbc-official/hpe-edtech-retention-completion-opt`

## 1. Khi nào kích hoạt
- Nền tảng EdTech hoặc khóa học trực tuyến có tỷ lệ hoàn thành (Completion Rate) thấp dưới 15-20% hoặc học viên bỏ dở sau tuần đầu tiên.
- Cần tăng tỷ lệ gia hạn gói học (Renewal Rate) hoặc mua tiếp khóa học nâng cao (Upsell) trên hệ thống học trực tuyến.
- Đội ngũ Product và Academic muốn thiết kế lại trải nghiệm Onboarding và hệ thống nhắc nhở (Nudge) dựa trên dữ liệu hành vi học viên.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Mô hình hành vi B=MAP của BJ Fogg (Behavior = Motivation + Ability + Prompt) ứng dụng trong thiết kế thói quen học tập.
- Khung Gamification Octalysis (Yu-kai Chou) tập trung vào động lực nội tại (Intrinsic Motivation) và gắn kết xã hội.
- Các chỉ số chuẩn ngành EdTech: Activation Rate, Week-1 Retention, Course Completion Rate, Net Promoter Score (NPS).

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Dữ liệu phễu học tập (Funnel Data)** | Tỷ lệ kích hoạt tài khoản sau mua, tỷ lệ hoàn thành bài 1, điểm rơi rụng theo từng tuần/module. |
| **Mô hình khóa học hiện tại** | Khóa tự học hoàn toàn (Self-paced), học theo đợt có cộng đồng (Cohort-based) hay kết hợp gia sư/mentor (Blended). |
| **Kênh tương tác với học viên** | App Push Notification, Email, Zalo ZNS, nhóm cộng đồng Facebook/Zalo/Discord. |
| **Phản hồi của học viên bỏ học** | Lý do phổ biến khiến học viên dừng học (bận việc, bài quá khó, thiếu người giải đáp, giao diện khó dùng). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Chẩn đoán Phễu học tập và xác định Điểm gãy (Drop-off Points)
  - Đo lường tỷ lệ chuyển đổi qua 4 mốc: Đã mua -> Kích hoạt & Hoàn thành bài đầu tiên trong 48h (Activation) -> Duy trì học tuần 2 -> Hoàn thành >= 80% khóa học.
  - Phân tích dữ liệu video để tìm chính xác bài học nào có tỷ lệ thoát đột biến (thường do video quá dài, bài tập đột ngột quá khó hoặc lỗi kỹ thuật).

### Bước 2: Tối ưu trải nghiệm 48 giờ đầu tiên (First-Mile Onboarding)
  - Thiết kế bài học đầu tiên cực ngắn (3-5 phút) giúp học viên đạt được một 'Chiến thắng nhỏ' (Quick Win) ngay trong phiên đăng nhập đầu tiên.
  - Cho phép học viên tự chọn mục tiêu lịch học hàng tuần (ví dụ 15 phút/ngày hoặc 3 buổi/tuần) để kích hoạt cam kết nhất quán (Commitment).

### Bước 3: Áp dụng Cơ chế nhắc học thông minh (Smart Nudges) và Gamification đúng cách
  - Thiết lập chuỗi nhắc nhở đa kênh theo hành vi (Triggered Messages): chúc mừng khi đạt chuỗi 3 ngày học liên tiếp (Streak); nhắn hỏi thăm nhẹ nhàng kèm link học tiếp khi vắng mặt 5 ngày.
  - Xây dựng hệ thống Huy hiệu (Badges), Thanh tiến độ (Progress Bar) và Bảng xếp hạng theo nhóm trình độ tương đương (tránh xếp hạng chung làm người mới nản chí).

### Bước 4: Bổ sung yếu tố Cộng đồng và Trách nhiệm giải trình (Accountability)
  - Chuyển đổi các khóa tự học khô khan sang mô hình Cohort-based (khai giảng theo đợt hàng tháng) hoặc ghép cặp bạn học (Study Buddy).
  - Tổ chức các buổi Office Hours / Live Q&A cố định hàng tuần với giảng viên/trợ giảng để giải tỏa điểm tắc kiến thức cho học viên.

### Bước 5: Đo lường hiệu quả cải tiến (A/B Testing) và Tối ưu tái đăng ký
  - Chạy thử nghiệm A/B cho từng thay đổi (ví dụ: gửi tin nhắn ZNS nhắc lịch học vs không gửi) và theo dõi mức tăng của Week-4 Retention.
  - Kích hoạt đề xuất lộ trình tiếp theo (Next-level Recommendation) ngay tại thời điểm học viên hoàn thành 80% khóa học hoặc nhận chứng chỉ.

## 5. Công thức & Quy tắc kiểm soát
- Tỷ lệ kích hoạt 48h (Activation Rate) = (Số học viên hoàn thành bài học đầu tiên trong 48h sau mua / Tổng số học viên mới) x 100% (Mục tiêu >= 70%).
- Tỷ lệ hoàn thành khóa học (Completion Rate) = (Số học viên hoàn thành >= 80% nội dung hoặc đạt chứng chỉ / Tổng số học viên kích hoạt) x 100%.
- Quy tắc 3 yếu tố B=MAP khi gửi thông báo nhắc học: Chỉ gửi nhắc nhở (Prompt) vào đúng khung giờ học viên thường rảnh (Ability) kèm 1 lý do khích lệ cụ thể (Motivation).

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Spam tin nhắn nhắc học mỗi ngày bằng nội dung rập khuôn khiến học viên tắt thông báo hoặc chặn tài khoản OA.
- [!] Lạm dụng Gamification (điểm ảo, vòng quay may mắn) nhưng nội dung bài giảng không giải quyết được vấn đề thực tế của người học.
- [!] Bỏ rơi học viên sau khi thanh toán thành công mà không có luồng hướng dẫn 48 giờ đầu tiên.

### Checklist đầu ra bắt buộc
- [ ] Báo cáo chẩn đoán phễu học tập (Learning Funnel Audit) xác định các điểm rơi rụng chính.
- [ ] Kịch bản Onboarding 48 giờ đầu tiên giúp học viên đạt Quick Win ngay buổi đầu.
- [ ] Ma trận kịch bản nhắc học tự động theo hành vi (Behavioral Nudges) cho ngày 3, 7, 14, 30.
- [ ] Đề xuất tính năng cộng đồng/Gamification và bộ chỉ số KPI theo dõi Retention hàng tuần.
