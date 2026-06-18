#Requires -Version 5.1
$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/pikachuprogrammer01/project-docs.git"
$SkillName = "project-docs"
$SkillDir = Join-Path $env:USERPROFILE ".claude\skills\$SkillName"
$TmpDir = [System.IO.Path]::Combine([System.IO.Path]::GetTempPath(), [System.Guid]::NewGuid().ToString())

Write-Host "🔧 Installing project-docs skill for Claude Code..." -ForegroundColor Cyan

# 检查 git
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Error: git is not installed. Please install git first." -ForegroundColor Red
    exit 1
}

# 克隆仓库（使用 Start-Process 避免 stderr 被当作错误）
$GitArgs = @("clone", "--depth", "1", $RepoUrl, $TmpDir)
$GitProcess = Start-Process -FilePath "git" -ArgumentList $GitArgs -Wait -PassThru -WindowStyle Hidden
if ($GitProcess.ExitCode -ne 0) {
    Write-Host "❌ Error: Failed to clone repository." -ForegroundColor Red
    exit 1
}

# 检查 .skill 文件
$SkillFile = Join-Path $TmpDir "$SkillName.skill"
if (-not (Test-Path $SkillFile)) {
    Write-Host "❌ Error: ${SkillName}.skill not found in repository." -ForegroundColor Red
    Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue
    exit 1
}

# 创建 Claude skills 目录
$ClaudeSkillsDir = Join-Path $env:USERPROFILE ".claude\skills"
New-Item -ItemType Directory -Force -Path $ClaudeSkillsDir | Out-Null

# 如果已存在，备份旧版本
if (Test-Path $SkillDir) {
    $BackupDir = Join-Path $ClaudeSkillsDir ".backup-${SkillName}-$(Get-Date -Format 'yyyyMMddHHmmss')"
    Write-Host "⚠️  Existing skill found. Backing up to: $BackupDir" -ForegroundColor Yellow
    Move-Item -Path $SkillDir -Destination $BackupDir -Force
}

# 创建标准 skill 文件夹结构
New-Item -ItemType Directory -Force -Path $SkillDir | Out-Null

# 将 .skill 文件内容复制为 SKILL.md
$SkillMdPath = Join-Path $SkillDir "SKILL.md"
Copy-Item -Path $SkillFile -Destination $SkillMdPath -Force

# 清理临时目录
Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue

Write-Host "✅ Successfully installed to: $SkillDir" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Usage:" -ForegroundColor White
Write-Host "   1. Restart Claude Code or start a new conversation" -ForegroundColor Gray
Write-Host "   2. Type: /skills  to verify it's loaded" -ForegroundColor Gray
Write-Host "   3. Or simply ask Claude to help write project documentation" -ForegroundColor Gray
Write-Host ""
Write-Host "📝 For Claude.ai (Web/Desktop):" -ForegroundColor White
Write-Host "   Import the .skill file directly from the repository" -ForegroundColor Gray
