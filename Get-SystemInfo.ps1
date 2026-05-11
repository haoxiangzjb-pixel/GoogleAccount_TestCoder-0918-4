function Get-SystemInfo {
    <#
    .SYNOPSIS
        Coleta informações do sistema e salva em um arquivo com nome aleatório.
    
    .DESCRIPTION
        Esta função obtém informações detalhadas do sistema operacional, hardware,
        rede e discos, e salva os dados em um arquivo JSON com nome aleatório.
    
    .PARAMETER OutputDir
        Diretório onde o arquivo será salvo. Padrão: diretório atual.
    
    .EXAMPLE
        Get-SystemInfo
        Salva as informações no diretório atual com nome aleatório.
    
    .EXAMPLE
        Get-SystemInfo -OutputDir "C:\Logs"
        Salva as informações no diretório C:\Logs.
    #>
    
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $false)]
        [string]$OutputDir = (Get-Location).Path
    )
    
    # Gerar nome aleatório para o arquivo
    $randomString = -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 12 | ForEach-Object {[char]$_})
    $timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
    $fileName = "SystemInfo_${timestamp}_${randomString}.json"
    $filePath = Join-Path -Path $OutputDir -ChildPath $fileName
    
    Write-Host "Coletando informações do sistema..." -ForegroundColor Cyan
    
    # Coletar informações do sistema
    $systemInfo = @{
        Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
        ComputerName = $env:COMPUTERNAME
        OS = @{
            Name = (Get-CimInstance Win32_OperatingSystem).Caption
            Version = (Get-CimInstance Win32_OperatingSystem).Version
            Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
            BuildNumber = (Get-CimInstance Win32_OperatingSystem).BuildNumber
            InstallDate = (Get-CimInstance Win32_OperatingSystem).InstallDate
            LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
            SystemDirectory = (Get-CimInstance Win32_OperatingSystem).SystemDirectory
            Locale = (Get-CimInstance Win32_OperatingSystem).Locale
        }
        Hardware = @{
            CPU = @{
                Name = (Get-CimInstance Win32_Processor).Name
                NumberOfCores = (Get-CimInstance Win32_Processor).NumberOfCores
                NumberOfLogicalProcessors = (Get-CimInstance Win32_Processor).NumberOfLogicalProcessors
                MaxClockSpeed = (Get-CimInstance Win32_Processor).MaxClockSpeed
            }
            Memory = @{
                TotalPhysicalMemoryGB = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
                AvailableMemoryGB = [math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1MB, 2)
            }
            BIOS = @{
                Manufacturer = (Get-CimInstance Win32_BIOS).Manufacturer
                SerialNumber = (Get-CimInstance Win32_BIOS).SerialNumber
                Version = (Get-CimInstance Win32_BIOS).SMBIOSBIOSVersion
                ReleaseDate = (Get-CimInstance Win32_BIOS).ReleaseDate
            }
            Motherboard = @{
                Manufacturer = (Get-CimInstance Win32_BaseBoard).Manufacturer
                Product = (Get-CimInstance Win32_BaseBoard).Product
                SerialNumber = (Get-CimInstance Win32_BaseBoard).SerialNumber
            }
        }
        Network = @{
            Adapters = Get-CimInstance Win32_NetworkAdapterConfiguration | 
                       Where-Object {$_.IPEnabled -eq $true} | 
                       Select-Object Description, IPAddress, IPSubnet, DefaultIPGateway, MACAddress, DHCPEnabled
            Hostname = $env:COMPUTERNAME
            Domain = $env:USERDOMAIN
        }
        Disk = @{
            Drives = Get-CimInstance Win32_LogicalDisk | 
                     Where-Object {$_.DriveType -eq 3} | 
                     Select-Object DeviceID, 
                                     @{Name="SizeGB";Expression={[math]::Round($_.Size/1GB,2)}}, 
                                     @{Name="FreeSpaceGB";Expression={[math]::Round($_.FreeSpace/1GB,2)}},
                                     FileSystem
        }
        Video = @{
            GraphicsCards = Get-CimInstance Win32_VideoController | 
                           Select-Object Name, AdapterRAM, DriverVersion, VideoProcessor
        }
        User = @{
            Username = $env:USERNAME
            UserDomain = $env:USERDOMAIN
            UserProfile = $env:USERPROFILE
        }
    }
    
    # Garantir que o diretório de saída existe
    if (-not (Test-Path -Path $OutputDir)) {
        New-Item -ItemType Directory -Path $OutputDir -Force | Out-Null
        Write-Host "Diretório criado: $OutputDir" -ForegroundColor Green
    }
    
    # Salvar as informações em arquivo JSON
    $systemInfo | ConvertTo-Json -Depth 10 | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "Informações do sistema salvas com sucesso!" -ForegroundColor Green
    Write-Host "Arquivo: $filePath" -ForegroundColor Yellow
    
    return $filePath
}
