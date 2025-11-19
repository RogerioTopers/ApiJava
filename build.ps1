Write-Host 'Building project (mvn -B -e clean package)'

if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    Write-Error 'mvn não encontrado. Instale Maven ou configure PATH antes de executar este script.'
    exit 1
}

mvn -B -e clean package

if ($LASTEXITCODE -ne 0) {
    Write-Error "Build falhou (exit code $LASTEXITCODE)"
    exit $LASTEXITCODE
}

Write-Host 'Build concluído com sucesso.'
