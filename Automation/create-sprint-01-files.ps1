$base = "docs\sprint-01-secure-aws-foundation"

$files = @(
    # Student manual
    "student-manual\chapter-01-welcome.md",
    "student-manual\chapter-02-what-is-cloud-engineering.md",
    "student-manual\chapter-03-business-scenario.md",
    "student-manual\chapter-04-aws-global-infrastructure.md",
    "student-manual\chapter-05-shared-responsibility-model.md",
    "student-manual\chapter-06-securing-an-aws-account.md",
    "student-manual\chapter-07-iam-fundamentals.md",
    "student-manual\chapter-08-aws-cli.md",
    "student-manual\chapter-09-linux-fundamentals.md",
    "student-manual\chapter-10-amazon-ec2.md",
    "student-manual\chapter-11-user-data.md",
    "student-manual\chapter-12-amazon-s3.md",
    "student-manual\chapter-13-cloudwatch.md",
    "student-manual\chapter-14-cloudtrail.md",
    "student-manual\chapter-15-aws-budgets.md",
    "student-manual\chapter-16-documentation-best-practices.md",
    "student-manual\chapter-17-sprint-review.md",
    "student-manual\chapter-18-interview-review.md",
    "student-manual\chapter-19-weekly-challenge.md",

    # Lab manual
    "lab-manual\lab-01-secure-root-account.md",
    "lab-manual\lab-02-create-iam-users.md",
    "lab-manual\lab-03-configure-aws-cli.md",
    "lab-manual\lab-04-launch-ec2.md",
    "lab-manual\lab-05-install-nginx.md",
    "lab-manual\lab-06-create-s3-static-website.md",
    "lab-manual\lab-07-cloudwatch-monitoring.md",
    "lab-manual\lab-08-cloudtrail.md",
    "lab-manual\lab-09-budget-alerts.md",
    "lab-manual\lab-10-github-documentation.md",

    # Workbook
    "workbook\reflection-questions.md",
    "workbook\architecture-worksheet.md",
    "workbook\command-practice.md",
    "workbook\daily-engineering-journal.md",
    "workbook\weekly-review.md",

    # Operations
    "operations\ticket-001-ec2-unreachable.md",
    "operations\ticket-002-cloudtrail-disabled.md",
    "operations\ticket-003-budget-alert-failed.md",
    "operations\ticket-004-s3-access-denied.md",
    "operations\ticket-005-user-data-failed.md",
    "operations\incident-template.md",
    "operations\rca-template.md",
    "operations\change-request-template.md",
    "operations\runbook-template.md",

    # Interview
    "interview\technical-questions.md",
    "interview\behavioral-questions.md",
    "interview\whiteboard-exercises.md",
    "interview\star-stories.md",
    "interview\mock-interview.md",

    # Presentation
    "presentation\executive-summary.md",
    "presentation\architecture-review.md",
    "presentation\client-presentation.md",

    # Terraform
    "terraform\main.tf",
    "terraform\variables.tf",
    "terraform\outputs.tf",
    "terraform\providers.tf",
    "terraform\versions.tf",
    "terraform\terraform.tfvars.example",
    "terraform\README.md",

    # Scripts
    "scripts\setup.sh",
    "scripts\aws-cli-commands.sh",
    "scripts\verify-environment.sh",
    "scripts\cleanup.sh",

    # Diagrams
    "diagrams\secure-aws-foundation.drawio",
    "diagrams\network-overview.drawio"
)

foreach ($relativePath in $files) {
    $fullPath = Join-Path $base $relativePath
    $directory = Split-Path $fullPath

    New-Item -ItemType Directory -Path $directory -Force | Out-Null

    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType File -Path $fullPath | Out-Null
        Write-Host "Created: $fullPath"
    }
    else {
        Write-Host "Skipped existing file: $fullPath"
    }
}