#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="020"
SKILL_SLUG="ent-trademark-registration-ipvietnam"
REPO_URL="https://github.com/vbc-official/ent-trademark-registration-ipvietnam.git"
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
  printf '  - %s: %s\n' "Mẫu nhãn hiệu" "File ảnh logo/chữ (kích thước chuẩn 8x8cm, rõ nét), mô tả màu sắc, ý nghĩa chữ/hình và phần từ ngữ không yêu cầu bảo hộ riêng (nếu có)."
  printf '  - %s: %s\n' "Danh mục sản phẩm/dịch vụ" "Liệt kê chi tiết các sản phẩm, dịch vụ thực tế sẽ gắn nhãn hiệu để áp nhóm theo Bảng phân loại Nice (nhóm 1 đến 45)."
  printf '  - %s: %s\n' "Thông tin Chủ đơn" "Tên đầy đủ, địa chỉ trên ĐKKD (hoặc CCCD nếu cá nhân đứng tên), email và số điện thoại."
  printf '  - %s: %s\n' "Quyền ưu tiên (nếu có)" "Thông tin đơn đầu tiên đã nộp ở nước ngoài trong vòng 6 tháng gần nhất (nếu yêu cầu hưởng quyền ưu tiên)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Báo cáo tra cứu sơ bộ và đánh giá khả năng bảo hộ nhãn hiệu."
  printf '%s\n' "2. [ ] Bảng phân nhóm hàng hóa/dịch vụ chuẩn theo Bảng phân loại Nice."
  printf '%s\n' "3. [ ] Tờ khai đăng ký nhãn hiệu hoàn chỉnh (Mẫu 08 NĐ 65/2023/NĐ-CP) kèm mẫu nhãn."
  printf '%s\n' "4. [ ] Bảng theo dõi lộ trình thẩm định đơn và mốc thời gian nộp phí cấp văn bằng."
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
