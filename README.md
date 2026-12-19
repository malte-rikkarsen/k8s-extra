# k8s-extra

Canary- und Blue-Green-Deployment Demo mit Kubernetes

Dieses Projekt demonstriert die Implementierung moderner Deployment-Strategien mit Kubernetes und Minikube. Im Mittelpunkt stehen Blue-Green- und Canary-Deployments, die eine kontrollierte Veröffentlichung neuer Anwendungsversionen, eine schrittweise Verteilung des Datenverkehrs und schnelle Rollbacks ohne längere Dienstunterbrechungen ermöglichen.

Die Anwendung besteht aus zwei Versionen (v1 und v2), die jeweils in separaten Kubernetes-Deployments mit zwei Replikaten betrieben werden. Kubernetes Services und NGINX Ingress übernehmen die Steuerung und Weiterleitung des Datenverkehrs zwischen den Anwendungsversionen.

Blue-Green-Deployment: Der Datenverkehr kann durch Änderung der Kubernetes-Service-Selektoren unmittelbar zwischen der stabilen (Blue) und der neuen (Green) Anwendungsversion umgeschaltet werden. Dadurch sind schnelle Releases und sofortige Rollbacks möglich.

Canary-Deployment: Der NGINX Ingress Controller verteilt den Datenverkehr anhand konfigurierbarer Gewichtungen zwischen der stabilen und der neuen Version. Die anfängliche Konfiguration leitet 80 % des Datenverkehrs an v1 und 20 % an v2 weiter. Der Anteil der Canary-Version kann schrittweise bis auf 100 % erhöht werden, bevor die vollständige Umstellung erfolgt.

Zusätzlich integriert das Projekt einen Observability-Stack mit Prometheus, Grafana und Jaeger. Prometheus sammelt Anwendungs- und Kubernetes-Metriken, Grafana visualisiert diese in Dashboards zur Überwachung der CPU- und Speicherauslastung und Jaeger wird für Distributed Tracing bereitgestellt. Kubernetes ServiceMonitor- und PrometheusRule-Ressourcen konfigurieren die Metrikerfassung und das Alerting.

Ein speziell erstelltes Shell-basiertes Runbook automatisiert die Einrichtung, Bereitstellung, Überwachung, Durchführung von Tests, Verkehrsumschaltung, Rollbacks und Bereinigung der Umgebung.

Verwendete Technologien:
- Kubernetes und Minikube
- Docker / HashiCorp HTTP Echo
- NGINX Ingress Controller
- Helm
- Prometheus
- Grafana
- Jaeger
- YAML
- Bash / Shell Scripting

Projektziele:
- Implementierung von Blue-Green- und Canary-Deployment-Strategien.
- Verwaltung mehrerer Anwendungsversionen innerhalb eines Kubernetes-Clusters.
- Kontrolle der Datenverkehrsverteilung zwischen stabilen und neuen Releases.
- Durchführung schneller Rollbacks und kontrollierter Updates.
- Überwachung von Infrastrukturressourcen und Anwendungsmetriken.
- 
Konfiguration von Monitoring-Alarmen und Distributed Tracing.
Automatisierung von Deployment- und Betriebsprozessen.

-----------------------------------------------------------------------------------------------------------------------------------------------
This project demonstrates the implementation of modern deployment strategies using Kubernetes and Minikube. It focuses on Blue-Green and Canary deployments, enabling controlled releases of new application versions, gradual traffic distribution, and fast rollbacks without prolonged service interruptions.

The application consists of two versions (v1 and v2), each running in separate Kubernetes Deployments with two replicas. Kubernetes Services and NGINX Ingress manage and route traffic between the application versions.

Blue-Green Deployment: Traffic can be switched directly between the stable (Blue) and new (Green) application versions by changing the Kubernetes Service selectors. This enables fast releases and immediate rollbacks.

Canary Deployment: The NGINX Ingress Controller distributes traffic between the stable and new versions using configurable weights. The initial configuration routes 80% of traffic to v1 and 20% to v2. The Canary version's traffic share can be gradually increased to 100% before completing the migration.

The project also integrates an observability stack consisting of Prometheus, Grafana, and Jaeger. Prometheus collects application and Kubernetes metrics, Grafana visualizes them in dashboards for monitoring CPU and memory usage, and Jaeger is provided for distributed tracing. Kubernetes ServiceMonitor and PrometheusRule resources configure metric collection and alerting.

A custom shell-based runbook automates environment setup, deployment, monitoring, testing, traffic switching, rollbacks, and environment cleanup.

Technologies Used:
- Kubernetes and Minikube
- Docker / HashiCorp HTTP Echo
- NGINX Ingress Controller
- Helm
- Prometheus
- Grafana
- Jaeger
- YAML
- Bash / Shell Scripting

Project Objectives
- Implement Blue-Green and Canary deployment strategies.
- Manage multiple application versions within a Kubernetes cluster.
- Control traffic distribution between stable and new releases.
- Perform fast rollbacks and controlled updates.
