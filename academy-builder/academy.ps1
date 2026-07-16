param(
    [Parameter(Position = 0, Mandatory = $true)]
    [ValidateSet("new", "version", "help")]
    [string] $Action,

    [Parameter(Position = 1)]
    [ValidateSet("chapter", "sprint", "lab", "ticket")]
    [string] $Resource,

    [int] $Sprint,

    [int] $Chapter,

    [string] $Title,

    [string] $NextChapter,

    [string] $SprintName
)

$ErrorActionPreference = "Stop"

$builderRoot = $PSScriptRoot
$configPath = Join-Path $builderRoot "config\academy-config.json"

function Show-AcademyHelp {
    Write-Host ""
    Write-Host "Cloud Engineer Academy Builder" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Usage:"
    Write-Host "  academy.ps1 new chapter [options]"
    Write-Host "  academy.ps1 version"
    Write-Host "  academy.ps1 help"
    Write-Host ""
    Write-Host "Example:"
    Write-Host '  .\academy-builder\academy.ps1 new chapter -Sprint 1 -Chapter 3 -Title "Business Scenario"'
    Write-Host ""
}

switch ($Action) {
    "new" {
        switch ($Resource) {
            "chapter" {
                if ($Sprint -le 0) {
                    throw "Provide a valid sprint number using -Sprint."
                }

                if ($Chapter -le 0) {
                    throw "Provide a valid chapter number using -Chapter."
                }

                if ([string]::IsNullOrWhiteSpace($Title)) {
                    throw "Provide a chapter title using -Title."
                }

                $commandPath = Join-Path `
                    $builderRoot `
                    "commands\new-chapter.ps1"

                $arguments = @{
                    Sprint  = $Sprint
                    Chapter = $Chapter
                    Title   = $Title
                }

                if (-not [string]::IsNullOrWhiteSpace($NextChapter)) {
                    $arguments.NextChapter = $NextChapter
                }

                if (-not [string]::IsNullOrWhiteSpace($SprintName)) {
                    $arguments.SprintName = $SprintName
                }

                & $commandPath @arguments
            }

            default {
                throw "The resource '$Resource' is not implemented yet."
            }
        }
    }

    "version" {
        if (-not (Test-Path -Path $configPath)) {
            throw "Configuration file not found: $configPath"
        }

        $config = Get-Content -Path $configPath -Raw |
            ConvertFrom-Json

        Write-Host ""
        Write-Host $config.academyName -ForegroundColor Cyan
        Write-Host "Release: $($config.release)"
        Write-Host "Author:  $($config.author)"
        Write-Host ""
    }

    "help" {
        Show-AcademyHelp
    }
}