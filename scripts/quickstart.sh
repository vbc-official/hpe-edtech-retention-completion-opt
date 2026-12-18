#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="370"
SKILL_SLUG="hpe-edtech-retention-completion-opt"
REPO_URL="https://github.com/vbc-official/hpe-edtech-retention-completion-opt.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Dữ liệu phễu học tập (Funnel Data)" "Tỷ lệ kích hoạt tài khoản sau mua, tỷ lệ hoàn thành bài 1, điểm rơi rụng theo từng tuần/module."
  printf '  - %s: %s\n' "Mô hình khóa học hiện tại" "Khóa tự học hoàn toàn (Self-paced), học theo đợt có cộng đồng (Cohort-based) hay kết hợp gia sư/mentor (Blended)."
  printf '  - %s: %s\n' "Kênh tương tác với học viên" "App Push Notification, Email, Zalo ZNS, nhóm cộng đồng Facebook/Zalo/Discord."
  printf '  - %s: %s\n' "Phản hồi của học viên bỏ học" "Lý do phổ biến khiến học viên dừng học (bận việc, bài quá khó, thiếu người giải đáp, giao diện khó dùng)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo chẩn đoán phễu học tập (Learning Funnel Audit) xác định các điểm rơi rụng chính."
  printf '%s\n' "2. [ ] Kịch bản Onboarding 48 giờ đầu tiên giúp học viên đạt Quick Win ngay buổi đầu."
  printf '%s\n' "3. [ ] Ma trận kịch bản nhắc học tự động theo hành vi (Behavioral Nudges) cho ngày 3, 7, 14, 30."
  printf '%s\n' "4. [ ] Đề xuất tính năng cộng đồng/Gamification và bộ chỉ số KPI theo dõi Retention hàng tuần."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
