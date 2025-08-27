param(
  [string]$DbHost = "localhost",
  [string]$DbUser = "postgres",
  [string]$DbName = "postgres",
  [int]$DbPort = 5432
)
$root = (Resolve-Path "$PSScriptRoot\..").Path
psql -h $DbHost -p $DbPort -U $DbUser -d $DbName -f "$root\sql\queries.sql" | Tee-Object -FilePath "$root\data\queries.out"