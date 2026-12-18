#!/usr/bin/env python3
"""Python runner and input validator for ent-trademark-registration-ipvietnam."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "020",
  "slug": "ent-trademark-registration-ipvietnam",
  "title": "Đăng ký bảo hộ Nhãn hiệu tại Cục Sở hữu trí tuệ",
  "description": "Hướng dẫn tra cứu khả năng bảo hộ, phân nhóm hàng hóa/dịch vụ theo Bảng phân loại Nice, chuẩn bị mẫu nhãn hiệu và nộp đơn đăng ký bảo hộ nhãn hiệu tại Cục Sở hữu trí tuệ Việt Nam.",
  "category": "Pháp lý Doanh nghiệp & Đăng ký Kinh doanh",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Mẫu nhãn hiệu",
      "detail": "File ảnh logo/chữ (kích thước chuẩn 8x8cm, rõ nét), mô tả màu sắc, ý nghĩa chữ/hình và phần từ ngữ không yêu cầu bảo hộ riêng (nếu có)."
    },
    {
      "field": "Danh mục sản phẩm/dịch vụ",
      "detail": "Liệt kê chi tiết các sản phẩm, dịch vụ thực tế sẽ gắn nhãn hiệu để áp nhóm theo Bảng phân loại Nice (nhóm 1 đến 45)."
    },
    {
      "field": "Thông tin Chủ đơn",
      "detail": "Tên đầy đủ, địa chỉ trên ĐKKD (hoặc CCCD nếu cá nhân đứng tên), email và số điện thoại."
    },
    {
      "field": "Quyền ưu tiên (nếu có)",
      "detail": "Thông tin đơn đầu tiên đã nộp ở nước ngoài trong vòng 6 tháng gần nhất (nếu yêu cầu hưởng quyền ưu tiên)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Phân nhóm Nice và tra cứu khả năng phân biệt của nhãn hiệu",
      "actions": [
        "Phân loại danh mục hàng hóa/dịch vụ vào đúng các nhóm từ 01 đến 45 theo Bảng phân loại Nice.",
        "Tra cứu sơ bộ và tra cứu đối chứng trên Thư viện số WIPO Publish / IPVN của Cục SHTT để đánh giá rủi ro trùng hoặc tương tự gây nhầm lẫn."
      ]
    },
    {
      "stepTitle": "Tinh chỉnh mẫu nhãn hiệu và loại trừ yếu tố mô tả",
      "actions": [
        "Loại bỏ các dấu hiệu mang tính mô tả trực tiếp sản phẩm/dịch vụ, dấu hiệu địa danh hoặc dấu hiệu bị cấm (quốc kỳ, quốc huy).",
        "Xác định rõ các thành phần không bảo hộ riêng (như 'Group', 'Viet Nam', 'Cafe', 'Organic') để tránh bị từ chối."
      ]
    },
    {
      "stepTitle": "Chuẩn bị Tờ khai và nộp đơn đăng ký nhãn hiệu",
      "actions": [
        "Soạn Tờ khai đăng ký nhãn hiệu theo Mẫu số 08 Phụ lục I Nghị định 65/2023/NĐ-CP.",
        "Gắn mẫu nhãn hiệu đúng kích thước quy định (tối đa 80mm x 80mm, tối thiểu 8mm x 8mm), nộp đơn và đóng lệ phí quốc gia (tính theo số nhóm và số sản phẩm vượt quá 6 sản phẩm/nhóm)."
      ]
    },
    {
      "stepTitle": "Theo dõi Thẩm định hình thức (1 tháng) và Công bố đơn (2 tháng)",
      "actions": [
        "Nhận Thông báo chấp nhận đơn hợp lệ về mặt hình thức (thường sau 01 tháng kể từ ngày nộp đơn).",
        "Theo dõi công bố đơn trên Công báo Sở hữu công nghiệp (trong vòng 02 tháng kể từ ngày chấp nhận đơn hợp lệ)."
      ]
    },
    {
      "stepTitle": "Theo dõi Thẩm định nội dung (9-12 tháng+) và Cấp Giấy chứng nhận",
      "actions": [
        "Theo dõi thông báo kết quả thẩm định nội dung; nếu có dự định từ chối, chuẩn bị văn bản giải trình/khiếu nại trong thời hạn quy định.",
        "Nộp lệ phí cấp văn bằng và nhận Giấy chứng nhận đăng ký nhãn hiệu (thời hạn bảo hộ 10 năm kể từ ngày nộp đơn, có thể gia hạn nhiều lần)."
      ]
    }
  ],
  "rules": [
    "Nguyên tắc nộp đơn đầu tiên (First-to-file): Quyền sở hữu thuộc về người nộp đơn hợp lệ có ngày nộp đơn (hoặc ngày ưu tiên) sớm nhất.",
    "Thời hạn bảo hộ: Giấy chứng nhận đăng ký nhãn hiệu có hiệu lực từ ngày cấp đến hết 10 năm kể từ ngày nộp đơn, có thể gia hạn liên tiếp nhiều lần, mỗi lần 10 năm.",
    "Nghĩa vụ sử dụng: Nhãn hiệu không được sử dụng liên tục trong 05 năm không có lý do chính đáng có thể bị bên thứ ba yêu cầu chấm dứt hiệu lực."
  ],
  "pitfalls": [
    "Nộp đơn ngay mà không tra cứu trước, mất 12-18 tháng chờ đợi rồi bị từ chối do trùng với nhãn hiệu đã đăng ký trước.",
    "Nhầm lẫn giữa việc đăng ký Tên doanh nghiệp trên ĐKKD với đăng ký Nhãn hiệu độc quyền tại Cục SHTT.",
    "Đăng ký bao vây quá ít nhóm hoặc chọn sai nhóm Nice so với sản phẩm kinh doanh thực tế (ví dụ: bán lẻ dùng nhóm 35 nhưng sản xuất hàng hóa lại ở nhóm khác)."
  ],
  "checklist": [
    "Báo cáo tra cứu sơ bộ và đánh giá khả năng bảo hộ nhãn hiệu.",
    "Bảng phân nhóm hàng hóa/dịch vụ chuẩn theo Bảng phân loại Nice.",
    "Tờ khai đăng ký nhãn hiệu hoàn chỉnh (Mẫu 08 NĐ 65/2023/NĐ-CP) kèm mẫu nhãn.",
    "Bảng theo dõi lộ trình thẩm định đơn và mốc thời gian nộp phí cấp văn bằng."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
