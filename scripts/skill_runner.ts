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
