# Kubernetes Blue-Green & Canary Demo

## First Time Setup (run once)

1. Right-click `setup.ps1` → **Run as Administrator**
2. Wait for all tools to install (~5 min)
3. **Restart your PC**
4. Open **Docker Desktop** and wait for it to fully start

## Starting the Demo

1. Copy all files to the same folder
2. Double-click `start.bat`
3. Two extra windows will open automatically (tunnel + Grafana) — **keep them open**

## What You'll Have Running

| URL | What |
|-----|------|
| http://myapp.local | Your app (v1 or v2) |
| http://localhost:3000 | Grafana (admin / prom-operator) |

## Blue-Green Switch Commands

```cmd
# Switch to v2 (Green):
kubectl patch service myapp-service -n demo -p "{\"spec\":{\"selector\":{\"version\":\"v2\"}}}"

# Rollback to v1 (Blue):
kubectl patch service myapp-service -n demo -p "{\"spec\":{\"selector\":{\"version\":\"v1\"}}}"

# Test:
curl http://myapp.local
```

## Canary Test (20% traffic to v2)

Run inside a test pod:
```cmd
kubectl run test --image=curlimages/curl -it --rm --restart=Never -n demo -- sh
for i in $(seq 1 20); do curl -s -H "Host: myapp.local" http://ingress-nginx-controller.ingress-nginx; echo; done
```

## Import Grafana Dashboard

1. Open http://localhost:3000
2. Dashboards → Import
3. Upload `dashboard.json`

## Shutting Down

```cmd
minikube stop
```

Next time just run `start.bat` again!