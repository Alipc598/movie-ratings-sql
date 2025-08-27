param(
  [string]$DbHost = "localhost",
  [string]$DbUser = "postgres",
  [string]$DbName = "postgres",
  [int]$DbPort = 5432
)
$root = (Resolve-Path "$PSScriptRoot\..").Path
psql -h $DbHost -p $DbPort -U $DbUser -d $DbName -f "$root\sql\schema.sql"
psql -h $DbHost -p $DbPort -U $DbUser -d $DbName -f "$root\sql\copy.sql"