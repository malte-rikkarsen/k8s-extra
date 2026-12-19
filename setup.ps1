# =============================================================
# setup.ps1 - Auto-installs everything needed for the K8s demo
# RIGHT-CLICK -> "Run as Administrator"
# =============================================================

# Pretty print helper
function Log($msg) { Write-Host "`n>>> $msg" -ForegroundColor Cyan }
function Ok($msg)  { Write-Host "    OK: $msg" -ForegroundColor Green }
function Err($msg) { Write-Host "    ERROR: $msg" -ForegroundColor Red }

Log "Starting Kubernetes Demo Setup..."
Log "This will install: Docker Desktop, Minikube, kubectl, Helm"
Write-Host "    Estimated time: 5-10 minutes (depending on internet speed)" -ForegroundColor Yellow

# Check if running as admin
if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Err "Please right-click setup.ps1 and select 'Run as Administrator'"
    pause
    exit 1
}

# =============================================================
# 1. Check winget
# =============================================================
Log "Checking winget..."
if (-not (Get-Command winget -ErrorAction SilentlyContinue)) {
    Err "winget not found. Please update Windows or install App Installer from the Microsoft Store."
    pause
    exit 1
}
Ok "winget is available"

# =============================================================
# 2. Install Docker Desktop
# =============================================================
Log "Installing Docker Desktop..."
if (Get-Command docker -ErrorAction SilentlyContinue) {
    Ok "Docker is already installed - skipping"
} else {
    winget install -e --id Docker.DockerDesktop --accept-source-agreements --accept-package-agreements
    Ok "Docker Desktop installed. NOTE: You will need to restart your PC after this script finishes!"
}

# =============================================================
# 3. Install Minikube
# =============================================================
Log "Installing Minikube..."
if (Get-Command minikube -ErrorAction SilentlyContinue) {
    Ok "Minikube is already installed - skipping"
} else {
    winget install -e --id Kubernetes.minikube --accept-source-agreements --accept-package-agreements
    Ok "Minikube installed"
}

# =============================================================
# 4. Install kubectl
# =============================================================
Log "Installing kubectl..."
if (Get-Command kubectl -ErrorAction SilentlyContinue) {
    Ok "kubectl is already installed - skipping"
} else {
    winget install -e --id Kubernetes.kubectl --accept-source-agreements --accept-package-agreements
    Ok "kubectl installed"
}

# =============================================================
# 5. Install Helm
# =============================================================
Log "Installing Helm..."
if (Get-Command helm -ErrorAction SilentlyContinue) {
    Ok "Helm is already installed - skipping"
} else {
    winget install -e --id Helm.Helm --accept-source-agreements --accept-package-agreements
    Ok "Helm installed"
}

# =============================================================
# 6. Add hosts entry
# =============================================================
Log "Adding myapp.local to hosts file..."
$hostsFile = "C:\Windows\System32\drivers\etc\hosts"
$entry = "127.0.0.1 myapp.local"
$content = Get-Content $hostsFile -ErrorAction SilentlyContinue
if ($content -match "myapp\.local") {
    Ok "myapp.local already in hosts file - skipping"
} else {
    Add-Content -Path $hostsFile -Value $entry
    Ok "Added myapp.local to hosts file"
}

# =============================================================
# Done
# =============================================================
Write-Host "`n=============================================" -ForegroundColor Green
Write-Host "  ALL TOOLS INSTALLED SUCCESSFULLY!" -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host @"

NEXT STEPS:
  1. RESTART YOUR PC (required for Docker Desktop)
  2. Open Docker Desktop and wait for it to fully start
  3. Open CMD and run: start.bat

"@ -ForegroundColor Yellow
pause
