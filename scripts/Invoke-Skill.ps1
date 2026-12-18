<#
.SYNOPSIS
PowerShell runner for standalone skill repository ent-trademark-registration-ipvietnam.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ent-trademark-registration-ipvietnam'
)

$ErrorActionPreference = 'Stop'
$SkillId = '020'
$SkillSlug = 'ent-trademark-registration-ipvietnam'
$RepoUrl = 'https://github.com/vbc-official/ent-trademark-registration-ipvietnam.git'

$RequiredInputs = @(
    @{ Field = 'Mẫu nhãn hiệu'; Detail = 'File ảnh logo/chữ (kích thước chuẩn 8x8cm, rõ nét), mô tả màu sắc, ý nghĩa chữ/hình và phần từ ngữ không yêu cầu bảo hộ riêng (nếu có).' },
    @{ Field = 'Danh mục sản phẩm/dịch vụ'; Detail = 'Liệt kê chi tiết các sản phẩm, dịch vụ thực tế sẽ gắn nhãn hiệu để áp nhóm theo Bảng phân loại Nice (nhóm 1 đến 45).' },
    @{ Field = 'Thông tin Chủ đơn'; Detail = 'Tên đầy đủ, địa chỉ trên ĐKKD (hoặc CCCD nếu cá nhân đứng tên), email và số điện thoại.' },
    @{ Field = 'Quyền ưu tiên (nếu có)'; Detail = 'Thông tin đơn đầu tiên đã nộp ở nước ngoài trong vòng 6 tháng gần nhất (nếu yêu cầu hưởng quyền ưu tiên).' }
)
$Checklist = @(
    'Báo cáo tra cứu sơ bộ và đánh giá khả năng bảo hộ nhãn hiệu.',
    'Bảng phân nhóm hàng hóa/dịch vụ chuẩn theo Bảng phân loại Nice.',
    'Tờ khai đăng ký nhãn hiệu hoàn chỉnh (Mẫu 08 NĐ 65/2023/NĐ-CP) kèm mẫu nhãn.',
    'Bảng theo dõi lộ trình thẩm định đơn và mốc thời gian nộp phí cấp văn bằng.'
)

$WorkflowSteps = @(
    @{ Step = 'Phân nhóm Nice và tra cứu khả năng phân biệt của nhãn hiệu'; Actions = @('Phân loại danh mục hàng hóa/dịch vụ vào đúng các nhóm từ 01 đến 45 theo Bảng phân loại Nice.', 'Tra cứu sơ bộ và tra cứu đối chứng trên Thư viện số WIPO Publish / IPVN của Cục SHTT để đánh giá rủi ro trùng hoặc tương tự gây nhầm lẫn.') },
    @{ Step = 'Tinh chỉnh mẫu nhãn hiệu và loại trừ yếu tố mô tả'; Actions = @('Loại bỏ các dấu hiệu mang tính mô tả trực tiếp sản phẩm/dịch vụ, dấu hiệu địa danh hoặc dấu hiệu bị cấm (quốc kỳ, quốc huy).', 'Xác định rõ các thành phần không bảo hộ riêng (như ''Group'', ''Viet Nam'', ''Cafe'', ''Organic'') để tránh bị từ chối.') },
    @{ Step = 'Chuẩn bị Tờ khai và nộp đơn đăng ký nhãn hiệu'; Actions = @('Soạn Tờ khai đăng ký nhãn hiệu theo Mẫu số 08 Phụ lục I Nghị định 65/2023/NĐ-CP.', 'Gắn mẫu nhãn hiệu đúng kích thước quy định (tối đa 80mm x 80mm, tối thiểu 8mm x 8mm), nộp đơn và đóng lệ phí quốc gia (tính theo số nhóm và số sản phẩm vượt quá 6 sản phẩm/nhóm).') },
    @{ Step = 'Theo dõi Thẩm định hình thức (1 tháng) và Công bố đơn (2 tháng)'; Actions = @('Nhận Thông báo chấp nhận đơn hợp lệ về mặt hình thức (thường sau 01 tháng kể từ ngày nộp đơn).', 'Theo dõi công bố đơn trên Công báo Sở hữu công nghiệp (trong vòng 02 tháng kể từ ngày chấp nhận đơn hợp lệ).') },
    @{ Step = 'Theo dõi Thẩm định nội dung (9-12 tháng+) và Cấp Giấy chứng nhận'; Actions = @('Theo dõi thông báo kết quả thẩm định nội dung; nếu có dự định từ chối, chuẩn bị văn bản giải trình/khiếu nại trong thời hạn quy định.', 'Nộp lệ phí cấp văn bằng và nhận Giấy chứng nhận đăng ký nhãn hiệu (thời hạn bảo hộ 10 năm kể từ ngày nộp đơn, có thể gia hạn nhiều lần).') }
)
$Rules = @(
    'Nguyên tắc nộp đơn đầu tiên (First-to-file): Quyền sở hữu thuộc về người nộp đơn hợp lệ có ngày nộp đơn (hoặc ngày ưu tiên) sớm nhất.',
    'Thời hạn bảo hộ: Giấy chứng nhận đăng ký nhãn hiệu có hiệu lực từ ngày cấp đến hết 10 năm kể từ ngày nộp đơn, có thể gia hạn liên tiếp nhiều lần, mỗi lần 10 năm.',
    'Nghĩa vụ sử dụng: Nhãn hiệu không được sử dụng liên tục trong 05 năm không có lý do chính đáng có thể bị bên thứ ba yêu cầu chấm dứt hiệu lực.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đăng ký bảo hộ Nhãn hiệu tại Cục Sở hữu trí tuệ'
            Category = 'Pháp lý Doanh nghiệp & Đăng ký Kinh doanh'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
