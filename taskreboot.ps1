# Script pour redémarrer le PC
$scriptContent = @"
# Redémarrage propre
Restart-Computer -Force
"@

# Chemin du script
$scriptPath = "C:\Scripts\RestartPC.ps1"

# Créer le dossier si nécessaire
if (!(Test-Path -Path "C:\Scripts")) {
    New-Item -ItemType Directory -Path "C:\Scripts"
}

# Écrire le contenu du script
Set-Content -Path $scriptPath -Value $scriptContent

# Détails de la tâche planifiée
$action = New-ScheduledTaskAction -Execute "Powershell.exe" -Argument "-File `"$scriptPath`""
$trigger = New-ScheduledTaskTrigger -Daily -At "05:00AM"
$principal = New-ScheduledTaskPrincipal -UserId "SYSTEM" -LogonType ServiceAccount -RunLevel Highest
$settings = New-ScheduledTaskSettingsSet -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -StartWhenAvailable -DontStopOnIdleEnd -RestartInterval (New-TimeSpan -Minutes 1) -RestartCount 3

# Nom de la tâche
$taskName = "Redemarrage Quotidien"

# Créer la tâche planifiée
Register-ScheduledTask -Action $action -Trigger $trigger -Principal $principal -Settings $settings -TaskName $taskName