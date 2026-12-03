Write-Host "Criando plano de energia de Alto Desempenho..."`r`n
$out = powercfg -duplicatescheme 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c
$guid = ($out | Select-String -Pattern '[0-9a-f]{8}(-[0-9a-f]{4}){3}-[0-9a-f]{12}').Matches.Value
powercfg -changename $guid "Alto Desempenho"
powercfg /setactive $guid
powercfg /list

Read-Host "Pressione qualquer tecla para finalizar..."