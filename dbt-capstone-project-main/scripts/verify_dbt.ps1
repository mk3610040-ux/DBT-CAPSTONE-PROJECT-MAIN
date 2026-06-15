Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Write-Host 'Installing Python dependencies with uv...'
uv sync

Write-Host 'Installing dbt packages...'
uv run dbt deps --project-dir airstats

Write-Host 'Parsing the dbt project...'
uv run dbt parse --project-dir airstats

Write-Host 'dbt verification completed successfully.'
