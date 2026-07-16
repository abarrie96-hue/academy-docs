
# Step 2: Create the chapter-generation script

#Inside `automation`, create:

# create-chapter.ps1

param(
    [Parameter(Mandatory = $true)]
    [int] $Sprint,

    [Parameter(Mandatory = $true)]
    [int] $Chapter,

    [Parameter(Mandatory = $true)]
    [string] $Title,

    [Parameter(Mandatory = $false)]
    [string] $NextChapter,

    [Parameter(Mandatory = $false)]
    [string] $SprintName
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($NextChapter)) {
    $NextChapter = "To be determined"
}

if ([string]::IsNullOrWhiteSpace($SprintName)) {
    $SprintName = "secure-aws-foundation"
}

function Convert-ToSlug {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Text
    )

    $slug = $Text.ToLowerInvariant()
    $slug = $slug -replace "[^a-z0-9\s-]", ""
    $slug = $slug -replace "\s+", "-"
    $slug = $slug -replace "-+", "-"

    return $slug.Trim("-")
}

$repositoryRoot = Split-Path -Parent $PSScriptRoot
$templatePath = Join-Path $PSScriptRoot "templates\chapter-template.md"

if (-not (Test-Path -Path $templatePath)) {
    throw "Template not found: $templatePath"
}

$sprintNumber = "{0:D2}" -f $Sprint
$chapterNumber = "{0:D2}" -f $Chapter
$titleSlug = Convert-ToSlug -Text $Title

$sprintFolder = "sprint-$sprintNumber-$SprintName"

$studentManualPath = Join-Path `
    $repositoryRoot `
    "docs\$sprintFolder\student-manual"

New-Item `
    -ItemType Directory `
    -Path $studentManualPath `
    -Force | Out-Null

$outputFile = Join-Path `
    $studentManualPath `
    "chapter-$chapterNumber-$titleSlug.md"

if (Test-Path -Path $outputFile) {
    throw "The chapter already exists: $outputFile"
}

$content = Get-Content -Path $templatePath -Raw

$content = $content.Replace(
    "{{CHAPTER_NUMBER}}",
    "Chapter $Chapter"
)

$content = $content.Replace(
    "{{CHAPTER_TITLE}}",
    $Title
)

$content = $content.Replace(
    "{{NEXT_CHAPTER}}",
    $NextChapter
)

Set-Content `
    -Path $outputFile `
    -Value $content `
    -Encoding utf8

Write-Host ""
Write-Host "Chapter created successfully." -ForegroundColor Green
Write-Host "Path: $outputFile" -ForegroundColor Cyan