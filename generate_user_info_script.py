import os
import sys
import random
import string
import getpass
import platform
import subprocess
from datetime import datetime

def get_user_info():
    """Get current user information"""
    user_info = {
        'username': getpass.getuser(),
        'home_dir': os.path.expanduser('~'),
        'current_dir': os.getcwd(),
        'platform': platform.system(),
        'platform_release': platform.release(),
        'platform_version': platform.version(),
        'hostname': platform.node(),
        'processor': platform.processor(),
        'machine': platform.machine(),
    }
    
    # Try to get additional system-specific info
    try:
        if platform.system() == "Linux":
            # Get Linux-specific info
            user_info['uid'] = os.getuid()
            user_info['gid'] = os.getgid()
            
            # Get distribution info if available
            try:
                with open('/etc/os-release', 'r') as f:
                    for line in f:
                        if line.startswith('PRETTY_NAME='):
                            user_info['distro'] = line.split('=', 1)[1].strip().strip('"')
                            break
            except FileNotFoundError:
                user_info['distro'] = 'Unknown'
    except Exception as e:
        print(f"Could not get some system info: {e}")
    
    return user_info

def generate_powershell_script(user_info):
    """Generate a PowerShell script with user information"""
    ps_script = f"""# Generated PowerShell script with user information
# Created on {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}

Write-Host "User Information Report" -ForegroundColor Green
Write-Host "=========================" -ForegroundColor Green

# User Information
$UserInfo = @{{"""

    for key, value in user_info.items():
        if isinstance(value, str):
            ps_script += f'''
    "{key}" = "{value}"'''
        else:
            ps_script += f'''
    "{key}" = {value}'''
    
    ps_script += '''
}

Write-Host ""
Write-Host "Collected Information:" -ForegroundColor Yellow
foreach ($key in $UserInfo.Keys) {
    Write-Host "$key : $($UserInfo[$key])"
}

# Save to a randomly named file
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomNum = Get-Random -Maximum 10000
$randomFileName = "UserInfo_$timestamp`_$randomNum.txt"

# Create output content
$output = "User Information Report`n"
$output += "=========================`n`n"
foreach ($key in $UserInfo.Keys) {
    $output += "$key : $($UserInfo[$key])`n"
}

$output | Out-File -FilePath $randomFileName
Write-Host "User information saved to: $randomFileName" -ForegroundColor Cyan
'''
    
    return ps_script

def main():
    # Get user information
    user_info = get_user_info()
    
    # Generate PowerShell script content
    ps_script = generate_powershell_script(user_info)
    
    # Generate random filename for the PowerShell script
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    ps_filename = f"get_user_info_{random_suffix}.ps1"
    
    # Write the PowerShell script to file
    with open(ps_filename, 'w') as f:
        f.write(ps_script)
    
    print(f"PowerShell script generated: {ps_filename}")
    print("The script will get user information and save it to a randomly named file when executed in a PowerShell environment.")

if __name__ == "__main__":
    main()