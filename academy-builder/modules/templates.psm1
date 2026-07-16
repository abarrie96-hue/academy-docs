function Get-AcademyTemplate {
    param(
        [Parameter(Mandatory = $true)]
        [string] $TemplatePath
    )

    if (-not (Test-Path -Path $TemplatePath)) {
        throw "Template not found: $TemplatePath"
    }

    return Get-Content -Path $TemplatePath -Raw
}

function Set-AcademyTemplateValue {
    param(
        [Parameter(Mandatory = $true)]
        [string] $Content,

        [Parameter(Mandatory = $true)]
        [string] $Placeholder,

        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string] $Value
    )

    return $Content.Replace($Placeholder, $Value)
}

function Convert-ToAcademySlug {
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

Export-ModuleMember -Function `
    Get-AcademyTemplate, `
    Set-AcademyTemplateValue, `
    Convert-ToAcademySlug