Write-Host 'Iniciando aplicação'

if (Get-Command mvn -ErrorAction SilentlyContinue) {
    Write-Host 'Usando: mvn spring-boot:run'
    mvn spring-boot:run
} elseif (Test-Path -Path 'target\demo-api-0.0.1-SNAPSHOT.jar') {
    Write-Host 'Executando jar gerado'
    java -jar target\demo-api-0.0.1-SNAPSHOT.jar
} else {
    Write-Error 'Nem mvn encontrado nem jar presente. Rode build primeiro: .\build.ps1'
    exit 1
}
