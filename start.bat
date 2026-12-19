@echo off
:: =============================================================
:: start.bat - Starts the entire Kubernetes demo in one click
:: Double-click this file after setup.ps1 has been run
:: =============================================================

echo.
echo  ===================================================
echo   Kubernetes Blue-Green / Canary Demo - Starting...
echo  ===================================================
echo.

:: Check Docker is running
echo [1/7] Checking Docker Desktop...
docker info >nul 2>&1
if %errorlevel% neq 0 (
    echo  ERROR: Docker Desktop is not running!
    echo  Please open Docker Desktop and wait for it to start, then run this again.
    pause
    exit /b 1
)
echo  OK: Docker is running

:: Start Minikube
echo.
echo [2/7] Starting Minikube cluster...
minikube start --cpus=4 --memory=8192 --driver=docker
if %errorlevel% neq 0 (
    echo  ERROR: Minikube failed to start
    pause
    exit /b 1
)
echo  OK: Minikube started

:: Enable addons
echo.
echo [3/7] Enabling addons...
minikube addons enable ingress
minikube addons enable metrics-server
echo  OK: Addons enabled

:: Apply manifests
echo.
echo [4/7] Deploying app (v1 and v2)...
kubectl apply -f 00-namespace-and-services.yaml
kubectl apply -f 01-deployments.yaml
kubectl apply -f 02-ingress.yaml
echo  OK: Manifests applied

:: Wait for pods
echo.
echo [5/7] Waiting for pods to be ready...
kubectl wait --for=condition=ready pod -l app=myapp -n demo --timeout=120s
echo  OK: All pods running

:: Install monitoring
echo.
echo [6/7] Installing Prometheus + Grafana (this takes 2-3 minutes)...
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts >nul 2>&1
helm repo update >nul 2>&1
helm install monitoring prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace
echo  OK: Monitoring stack installed

:: Start tunnel in new window
echo.
echo [7/7] Starting minikube tunnel (opens in new window - keep it open!)...
start "Minikube Tunnel" cmd /k "minikube tunnel"
timeout /t 3 >nul

:: Start Grafana port-forward in new window
echo  Starting Grafana port-forward (opens in new window - keep it open!)...
start "Grafana" cmd /k "kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring"

:: Done
echo.
echo  ===================================================
echo   SETUP COMPLETE!
echo  ===================================================
echo.
echo   App:     http://myapp.local
echo   Grafana: http://localhost:3000  (admin / prom-operator)
echo.
echo   Test Blue-Green switch:
echo     kubectl patch service myapp-service -n demo -p "{\"spec\":{\"selector\":{\"version\":\"v2\"}}}"
echo     curl http://myapp.local
echo.
echo   Rollback to v1:
echo     kubectl patch service myapp-service -n demo -p "{\"spec\":{\"selector\":{\"version\":\"v1\"}}}"
echo     curl http://myapp.local
echo.
pause
