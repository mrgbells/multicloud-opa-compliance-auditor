Param(
  [Parameter(Mandatory=$true)]
  [string]$FixtureDir
)

if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
  Write-Error "terraform not found in PATH."
  exit 1
}

Push-Location $FixtureDir

terraform init -input=false -upgrade=false | Out-Host
terraform fmt | Out-Host
terraform plan -refresh=false -input=false -out=tfplan | Out-Host
terraform show -json tfplan | Out-File -Encoding utf8 plan.json
Remove-Item -Force tfplan -ErrorAction SilentlyContinue

Pop-Location
Write-Host "Wrote: $FixtureDir\plan.json"
