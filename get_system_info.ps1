function Get-SystemInfo {
    # Obter informações do sistema
    $systemInfo = Get-ComputerInfo
    $biosInfo = Get-WmiObject -Class Win32_BIOS
    $osInfo = Get-WmiObject -Class Win32_OperatingSystem
    $processorInfo = Get-WmiObject -Class Win32_Processor
    $memoryInfo = Get-WmiObject -Class Win32_ComputerSystem

    # Criar objeto com as informações relevantes
    $info = @"
Sistema:
  Modelo: $($systemInfo.CsModel)
  Fabricante: $($systemInfo.CsManufacturer)
  Nome do Computador: $($systemInfo.CsName)
  Usuário: $($systemInfo.CsUserName)

BIOS:
  Versão: $($biosInfo.SMBIOSBIOSVersion)
  Data de Lançamento: $($biosInfo.ReleaseDate)

Sistema Operacional:
  Nome: $($osInfo.Caption)
  Versão: $($osInfo.Version)
  Arquitetura: $($osInfo.OSArchitecture)

Processador:
  Nome: $($processorInfo.Name)
  Núcleos: $($processorInfo.NumberOfCores)

Memória:
  Total (GB): $([math]::Round($memoryInfo.TotalPhysicalMemory / 1GB, 2))
"@

    # Gerar nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Random -Maximum 1000000) + ".txt"

    # Salvar informações no arquivo
    $info | Out-File -FilePath $randomFileName -Encoding UTF8

    Write-Output "Informações do sistema salvas no arquivo: $randomFileName"
}

# Chamar a função
Get-SystemInfo