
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
    [string] $NextChapter = "To be determined",

    [Parameter(Mandatory = $false)]
    [string] $SprintName
)

$ErrorActionPreference = "Stop"

$builderRoot = Split-Path -Parent $PSScriptRoot
$repositoryRoot = Split-Path -Parent $builderRoot

Import-Module `
    (Join-Path $builderRoot "modules\logging.psm1") `
    -Force

Import-Module `
    (Join-Path $builderRoot "modules\filesystem.psm1") `
    -Force

Import-Module `
    (Join-Path $builderRoot "modules\templates.psm1") `
    -Force

$configPath = Join-Path $builderRoot "config\academy-config.json"

if (-not (Test-Path -Path $configPath)) {
    throw "Academy configuration not found: $configPath"
}

$config = Get-Content -Path $configPath -Raw | ConvertFrom-Json

if ([string]::IsNullOrWhiteSpace($SprintName)) {
    $SprintName = $config.defaultSprint
}

$sprintNumber = "{0:D2}" -f $Sprint
$chapterNumber = "{0:D2}" -f $Chapter
$titleSlug = Convert-ToAcademySlug -Text $Title

$sprintFolder = "sprint-$sprintNumber-$SprintName"

$studentManualPath = Join-Path `
    $repositoryRoot `
    "docs\$sprintFolder\student-manual"

New-AcademyDirectory -Path $studentManualPath | Out-Null

$templatePath = Join-Path `
    $builderRoot `
    "templates\chapter-template.md"

$outputFile = Join-Path `
    $studentManualPath `
    "chapter-$chapterNumber-$titleSlug.md"

Assert-AcademyFileDoesNotExist -Path $outputFile

Write-AcademyLog `
    -Message "Loading chapter template." `
    -Level Info

$content = Get-AcademyTemplate -TemplatePath $templatePath

$content = Set-AcademyTemplateValue `
    -Content $content `
    -Placeholder "{{CHAPTER_NUMBER}}" `
    -Value "Chapter $Chapter"

$content = Set-AcademyTemplateValue `
    -Content $content `
    -Placeholder "{{CHAPTER_TITLE}}" `
    -Value $Title

$content = Set-AcademyTemplateValue `
    -Content $content `
    -Placeholder "{{NEXT_CHAPTER}}" `
    -Value $NextChapter

Set-Content `
    -Path $outputFile `
    -Value $content `
    -Encoding utf8

Write-AcademyLog `
    -Message "Chapter created: $outputFile" `
    -Level Success