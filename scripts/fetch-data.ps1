# dl ml-100k and unzip -> data/ml-100k
$u = "http://files.grouplens.org/datasets/movielens/ml-100k.zip"
$new = "data/ml-100k.zip"
$dir = "data/ml-100k"
Invoke-WebRequest -Uri $u -OutFile $new
Expand-Archive -Path $new -DestinationPath "data" -Force
if (-not (Test-Path $dir)) { Rename-Item -Path "data/ml-100k" -NewName "ml-100k" -ErrorAction SilentlyContinue }
