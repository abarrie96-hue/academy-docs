function Write-AcademyLog {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Message,

        [ValidateSet("Info", "Success", "Warning", "Error")]
        [string] $Level = "Info"
    )

    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    switch ($Level) {
        "Info" {
            Write-Host "[$timestamp] [INFO] $Message" -ForegroundColor Cyan
        }

        "Success" {
            Write-Host "[$timestamp] [SUCCESS] $Message" -ForegroundColor Green
        }

        "Warning" {
            Write-Host "[$timestamp] [WARNING] $Message" -ForegroundColor Yellow
        }

        "Error" {
            Write-Host "[$timestamp] [ERROR] $Message" -ForegroundColor Red
        }
    }
}

Export-ModuleMember -Function Write-AcademyLog