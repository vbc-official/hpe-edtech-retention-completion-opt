<#
.SYNOPSIS
PowerShell runner for standalone skill repository hpe-edtech-retention-completion-opt.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/hpe-edtech-retention-completion-opt'
)

$ErrorActionPreference = 'Stop'
$SkillId = '370'
$SkillSlug = 'hpe-edtech-retention-completion-opt'
$RepoUrl = 'https://github.com/vbc-official/hpe-edtech-retention-completion-opt.git'

$RequiredInputs = @(
    @{ Field = 'Dữ liệu phễu học tập (Funnel Data)'; Detail = 'Tỷ lệ kích hoạt tài khoản sau mua, tỷ lệ hoàn thành bài 1, điểm rơi rụng theo từng tuần/module.' },
    @{ Field = 'Mô hình khóa học hiện tại'; Detail = 'Khóa tự học hoàn toàn (Self-paced), học theo đợt có cộng đồng (Cohort-based) hay kết hợp gia sư/mentor (Blended).' },
    @{ Field = 'Kênh tương tác với học viên'; Detail = 'App Push Notification, Email, Zalo ZNS, nhóm cộng đồng Facebook/Zalo/Discord.' },
    @{ Field = 'Phản hồi của học viên bỏ học'; Detail = 'Lý do phổ biến khiến học viên dừng học (bận việc, bài quá khó, thiếu người giải đáp, giao diện khó dùng).' }
)
$Checklist = @(
    'Báo cáo chẩn đoán phễu học tập (Learning Funnel Audit) xác định các điểm rơi rụng chính.',
    'Kịch bản Onboarding 48 giờ đầu tiên giúp học viên đạt Quick Win ngay buổi đầu.',
    'Ma trận kịch bản nhắc học tự động theo hành vi (Behavioral Nudges) cho ngày 3, 7, 14, 30.',
    'Đề xuất tính năng cộng đồng/Gamification và bộ chỉ số KPI theo dõi Retention hàng tuần.'
)

$WorkflowSteps = @(
    @{ Step = 'Chẩn đoán Phễu học tập và xác định Điểm gãy (Drop-off Points)'; Actions = @('Đo lường tỷ lệ chuyển đổi qua 4 mốc: Đã mua -> Kích hoạt & Hoàn thành bài đầu tiên trong 48h (Activation) -> Duy trì học tuần 2 -> Hoàn thành >= 80% khóa học.', 'Phân tích dữ liệu video để tìm chính xác bài học nào có tỷ lệ thoát đột biến (thường do video quá dài, bài tập đột ngột quá khó hoặc lỗi kỹ thuật).') },
    @{ Step = 'Tối ưu trải nghiệm 48 giờ đầu tiên (First-Mile Onboarding)'; Actions = @('Thiết kế bài học đầu tiên cực ngắn (3-5 phút) giúp học viên đạt được một ''Chiến thắng nhỏ'' (Quick Win) ngay trong phiên đăng nhập đầu tiên.', 'Cho phép học viên tự chọn mục tiêu lịch học hàng tuần (ví dụ 15 phút/ngày hoặc 3 buổi/tuần) để kích hoạt cam kết nhất quán (Commitment).') },
    @{ Step = 'Áp dụng Cơ chế nhắc học thông minh (Smart Nudges) và Gamification đúng cách'; Actions = @('Thiết lập chuỗi nhắc nhở đa kênh theo hành vi (Triggered Messages): chúc mừng khi đạt chuỗi 3 ngày học liên tiếp (Streak); nhắn hỏi thăm nhẹ nhàng kèm link học tiếp khi vắng mặt 5 ngày.', 'Xây dựng hệ thống Huy hiệu (Badges), Thanh tiến độ (Progress Bar) và Bảng xếp hạng theo nhóm trình độ tương đương (tránh xếp hạng chung làm người mới nản chí).') },
    @{ Step = 'Bổ sung yếu tố Cộng đồng và Trách nhiệm giải trình (Accountability)'; Actions = @('Chuyển đổi các khóa tự học khô khan sang mô hình Cohort-based (khai giảng theo đợt hàng tháng) hoặc ghép cặp bạn học (Study Buddy).', 'Tổ chức các buổi Office Hours / Live Q&A cố định hàng tuần với giảng viên/trợ giảng để giải tỏa điểm tắc kiến thức cho học viên.') },
    @{ Step = 'Đo lường hiệu quả cải tiến (A/B Testing) và Tối ưu tái đăng ký'; Actions = @('Chạy thử nghiệm A/B cho từng thay đổi (ví dụ: gửi tin nhắn ZNS nhắc lịch học vs không gửi) và theo dõi mức tăng của Week-4 Retention.', 'Kích hoạt đề xuất lộ trình tiếp theo (Next-level Recommendation) ngay tại thời điểm học viên hoàn thành 80% khóa học hoặc nhận chứng chỉ.') }
)
$Rules = @(
    'Tỷ lệ kích hoạt 48h (Activation Rate) = (Số học viên hoàn thành bài học đầu tiên trong 48h sau mua / Tổng số học viên mới) x 100% (Mục tiêu >= 70%).',
    'Tỷ lệ hoàn thành khóa học (Completion Rate) = (Số học viên hoàn thành >= 80% nội dung hoặc đạt chứng chỉ / Tổng số học viên kích hoạt) x 100%.',
    'Quy tắc 3 yếu tố B=MAP khi gửi thông báo nhắc học: Chỉ gửi nhắc nhở (Prompt) vào đúng khung giờ học viên thường rảnh (Ability) kèm 1 lý do khích lệ cụ thể (Motivation).'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tối ưu tỷ lệ hoàn thành khóa học và duy trì học viên trên nền tảng EdTech'
            Category = 'Y tế, Dược, Mỹ phẩm, TPCN & Giáo dục'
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
