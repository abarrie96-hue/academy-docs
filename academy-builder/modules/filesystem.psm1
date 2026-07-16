function New-AcademyDirectory {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Path
    )

    if (-not (Test-Path -Path $Path)) {
        New-Item -ItemType Directory -Path $Path -Force | Out-Null
    }

    return (Resolve-Path -Path $Path).Path
}

function Assert-AcademyFileDoesNotExist {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Path
    )

    if (Test-Path -Path $Path) {
        throw "The file already exists: $Path"
    }
}

Export-ModuleMember -Function `
    New-AcademyDirectory, `
    Assert-AcademyFileDoesNotExist