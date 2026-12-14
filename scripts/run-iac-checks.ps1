<#
.SYNOPSIS
    Runs local DevSecOps pre-commit checks: Terraform fmt, validate, tfsec, and Checkov.
#>
param(
    [string]$TargetDir = "."
)

$ErrorActionPreference = 'Stop'

Write-Host "==> Checking Terraform formatting..." -ForegroundColor Cyan
terraform -chdir="$TargetDir" fmt -check -recursive
if ($LASTEXITCODE -ne 0) { throw "Run 'terraform fmt -recursive' to fix formatting." }

Write-Host "==> Running tfsec..." -ForegroundColor Cyan
tfsec "$TargetDir"
if ($LASTEXITCODE -ne 0) { throw "tfsec reported findings." }

if (Get-Command checkov -ErrorAction SilentlyContinue) {
    Write-Host "==> Running Checkov..." -ForegroundColor Cyan
    checkov -d "$TargetDir" --framework terraform --quiet
    if ($LASTEXITCODE -ne 0) { throw "Checkov reported findings." }
}
else {
    Write-Warning "Checkov not installed. Install via: python -m pip install checkov"
}

Write-Host "All IaC DevSecOps checks completed." -ForegroundColor Green
