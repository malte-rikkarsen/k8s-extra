# =============================================================
# RUNBOOK - Blue-Green & Canary Deployment Demo
# Complete list of commands to run the whole demo
# =============================================================

# ---------------------------------------------------------------
# STEP 0: Start Minikube (Person 1)
# ---------------------------------------------------------------
minikube start --cpus=4 --memory=8192

# Enable ingress addon (required for Ingress to work)
minikube addons enable ingress

# Enable metrics-server (for kubectl top commands)
minikube addons enable metrics-server

# Share cluster access with teammates (they run this on their machines)
# Person 1 runs: minikube ip  -> share the IP
# Everyone adds to /etc/hosts:  <minikube-ip> myapp.local


# ---------------------------------------------------------------
# STEP 1: Deploy the app (Person 1)
# ---------------------------------------------------------------
kubectl apply -f 00-namespace-and-services.yaml
kubectl apply -f 01-deployments.yaml
kubectl apply -f 02-ingress.yaml

# Verify everything is running
kubectl get pods -n demo
kubectl get services -n demo
kubectl get ingress -n demo


# ---------------------------------------------------------------
# STEP 2: Install observability stack (Person 3)
# ---------------------------------------------------------------

# Add Helm repos
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add jaegertracing https://jaegertracing.github.io/helm-charts
helm repo update

# Install Prometheus + Grafana (takes ~2 min)
helm install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace

# Install Jaeger (all-in-one mode for demo)
helm install jaeger jaegertracing/jaeger \
  --namespace monitoring \
  --set allInOne.enabled=true \
  --set collector.enabled=false \
  --set query.enabled=false \
  --set agent.enabled=false

# Apply the ServiceMonitor
kubectl apply -f 03-monitoring.yaml

# Access Grafana (default login: admin / prom-operator)
kubectl port-forward svc/monitoring-grafana 3000:80 -n monitoring

# Access Jaeger UI
kubectl port-forward svc/jaeger-query 16686:16686 -n monitoring


# ---------------------------------------------------------------
# BLUE-GREEN DEMO: Switch traffic from v1 to v2
# ---------------------------------------------------------------

# Currently on v1 - test it:
curl http://myapp.local
# Expected: "Hello from VERSION 1 (Blue) 🔵"

# Switch to v2 by patching the service selector:
kubectl patch service myapp-service -n demo \
  -p '{"spec":{"selector":{"version":"v2"}}}'

# Test again:
curl http://myapp.local
# Expected: "Hello from VERSION 2 (Green) 🟢"

# ROLLBACK to v1 (instant!):
kubectl patch service myapp-service -n demo \
  -p '{"spec":{"selector":{"version":"v1"}}}'


# ---------------------------------------------------------------
# CANARY DEMO: Gradually shift traffic to v2
# ---------------------------------------------------------------

# Start at 20% canary (already in 02-ingress.yaml)
# Test by hitting the endpoint many times - ~1 in 5 should say v2:
for i in $(seq 1 20); do curl -s http://myapp.local; echo; done

# Increase canary to 50%:
kubectl annotate ingress myapp-canary-ingress -n demo \
  nginx.ingress.kubernetes.io/canary-weight="50" --overwrite

# Promote canary to 100% (full rollout):
kubectl annotate ingress myapp-canary-ingress -n demo \
  nginx.ingress.kubernetes.io/canary-weight="100" --overwrite

# Rollback canary (drop back to 0%):
kubectl annotate ingress myapp-canary-ingress -n demo \
  nginx.ingress.kubernetes.io/canary-weight="0" --overwrite


# ---------------------------------------------------------------
# USEFUL MONITORING COMMANDS
# ---------------------------------------------------------------

# Watch pods in real time
kubectl get pods -n demo -w

# Check resource usage (requires metrics-server)
kubectl top pods -n demo

# Check which version the service is currently pointing to
kubectl get service myapp-service -n demo -o jsonpath='{.spec.selector}'

# View logs from v1 pods
kubectl logs -l version=v1 -n demo

# View logs from v2 pods
kubectl logs -l version=v2 -n demo

# Describe ingress (shows canary weight)
kubectl describe ingress myapp-canary-ingress -n demo


# ---------------------------------------------------------------
# CLEANUP
# ---------------------------------------------------------------
kubectl delete namespace demo
helm uninstall monitoring -n monitoring
helm uninstall jaeger -n monitoring
minikube stop
