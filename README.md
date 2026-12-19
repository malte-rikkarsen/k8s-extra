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
