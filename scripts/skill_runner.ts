import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "370",
  "slug": "hpe-edtech-retention-completion-opt",
  "title": "Tối ưu tỷ lệ hoàn thành khóa học và duy trì học viên trên nền tảng EdTech",
  "description": "Phân tích phễu hành trình học tập (Learning Funnel), phát hiện điểm rơi rụng (Drop-off) và thiết kế các cơ chế thúc đẩy động lực (Gamification, Cohort-based, Nhắc học thông minh) để tăng tỷ lệ hoàn thành khóa học và tái đăng ký.",
  "category": "Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Dữ liệu phễu học tập (Funnel Data)",
      "detail": "Tỷ lệ kích hoạt tài khoản sau mua, tỷ lệ hoàn thành bài 1, điểm rơi rụng theo từng tuần/module."
    },
    {
      "field": "Mô hình khóa học hiện tại",
      "detail": "Khóa tự học hoàn toàn (Self-paced), học theo đợt có cộng đồng (Cohort-based) hay kết hợp gia sư/mentor (Blended)."
    },
    {
      "field": "Kênh tương tác với học viên",
      "detail": "App Push Notification, Email, Zalo ZNS, nhóm cộng đồng Facebook/Zalo/Discord."
    },
    {
      "field": "Phản hồi của học viên bỏ học",
      "detail": "Lý do phổ biến khiến học viên dừng học (bận việc, bài quá khó, thiếu người giải đáp, giao diện khó dùng)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Chẩn đoán Phễu học tập và xác định Điểm gãy (Drop-off Points)",
      "actions": [
        "Đo lường tỷ lệ chuyển đổi qua 4 mốc: Đã mua -> Kích hoạt & Hoàn thành bài đầu tiên trong 48h (Activation) -> Duy trì học tuần 2 -> Hoàn thành >= 80% khóa học.",
        "Phân tích dữ liệu video để tìm chính xác bài học nào có tỷ lệ thoát đột biến (thường do video quá dài, bài tập đột ngột quá khó hoặc lỗi kỹ thuật)."
      ]
    },
    {
      "stepTitle": "Tối ưu trải nghiệm 48 giờ đầu tiên (First-Mile Onboarding)",
      "actions": [
        "Thiết kế bài học đầu tiên cực ngắn (3-5 phút) giúp học viên đạt được một 'Chiến thắng nhỏ' (Quick Win) ngay trong phiên đăng nhập đầu tiên.",
        "Cho phép học viên tự chọn mục tiêu lịch học hàng tuần (ví dụ 15 phút/ngày hoặc 3 buổi/tuần) để kích hoạt cam kết nhất quán (Commitment)."
      ]
    },
    {
      "stepTitle": "Áp dụng Cơ chế nhắc học thông minh (Smart Nudges) và Gamification đúng cách",
      "actions": [
        "Thiết lập chuỗi nhắc nhở đa kênh theo hành vi (Triggered Messages): chúc mừng khi đạt chuỗi 3 ngày học liên tiếp (Streak); nhắn hỏi thăm nhẹ nhàng kèm link học tiếp khi vắng mặt 5 ngày.",
        "Xây dựng hệ thống Huy hiệu (Badges), Thanh tiến độ (Progress Bar) và Bảng xếp hạng theo nhóm trình độ tương đương (tránh xếp hạng chung làm người mới nản chí)."
      ]
    },
    {
      "stepTitle": "Bổ sung yếu tố Cộng đồng và Trách nhiệm giải trình (Accountability)",
      "actions": [
        "Chuyển đổi các khóa tự học khô khan sang mô hình Cohort-based (khai giảng theo đợt hàng tháng) hoặc ghép cặp bạn học (Study Buddy).",
        "Tổ chức các buổi Office Hours / Live Q&A cố định hàng tuần với giảng viên/trợ giảng để giải tỏa điểm tắc kiến thức cho học viên."
      ]
    },
    {
      "stepTitle": "Đo lường hiệu quả cải tiến (A/B Testing) và Tối ưu tái đăng ký",
      "actions": [
        "Chạy thử nghiệm A/B cho từng thay đổi (ví dụ: gửi tin nhắn ZNS nhắc lịch học vs không gửi) và theo dõi mức tăng của Week-4 Retention.",
        "Kích hoạt đề xuất lộ trình tiếp theo (Next-level Recommendation) ngay tại thời điểm học viên hoàn thành 80% khóa học hoặc nhận chứng chỉ."
      ]
    }
  ],
  "rules": [
    "Tỷ lệ kích hoạt 48h (Activation Rate) = (Số học viên hoàn thành bài học đầu tiên trong 48h sau mua / Tổng số học viên mới) x 100% (Mục tiêu >= 70%).",
    "Tỷ lệ hoàn thành khóa học (Completion Rate) = (Số học viên hoàn thành >= 80% nội dung hoặc đạt chứng chỉ / Tổng số học viên kích hoạt) x 100%.",
    "Quy tắc 3 yếu tố B=MAP khi gửi thông báo nhắc học: Chỉ gửi nhắc nhở (Prompt) vào đúng khung giờ học viên thường rảnh (Ability) kèm 1 lý do khích lệ cụ thể (Motivation)."
  ],
  "pitfalls": [
    "Spam tin nhắn nhắc học mỗi ngày bằng nội dung rập khuôn khiến học viên tắt thông báo hoặc chặn tài khoản OA.",
    "Lạm dụng Gamification (điểm ảo, vòng quay may mắn) nhưng nội dung bài giảng không giải quyết được vấn đề thực tế của người học.",
    "Bỏ rơi học viên sau khi thanh toán thành công mà không có luồng hướng dẫn 48 giờ đầu tiên."
  ],
  "checklist": [
    "Báo cáo chẩn đoán phễu học tập (Learning Funnel Audit) xác định các điểm rơi rụng chính.",
    "Kịch bản Onboarding 48 giờ đầu tiên giúp học viên đạt Quick Win ngay buổi đầu.",
    "Ma trận kịch bản nhắc học tự động theo hành vi (Behavioral Nudges) cho ngày 3, 7, 14, 30.",
    "Đề xuất tính năng cộng đồng/Gamification và bộ chỉ số KPI theo dõi Retention hàng tuần."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
