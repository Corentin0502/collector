# Collector.shop

Application web de vente d'objets de collection entre particuliers.

## Stack
Angular · Spring Boot · PostgreSQL · Keycloak · RabbitMQ · Jenkins · SonarQube · Trivy · Docker · Kubernetes · Prometheus · Grafana

## Structure
- `services/` : microservices et gateway
- `frontend/` : application Angular
- `deploy/` : charts Helm et manifests Kubernetes
- `tests/` : tests d'acceptation et de charge
- `docs/` : architecture, backlog, protocole d'expérimentation, plan de remédiation

## Lancement local
1. Copier `.env.example` en `.env` et définir les mots de passe.
2. `docker compose up -d`
3. Keycloak : http://localhost:8080 · RabbitMQ : http://localhost:15672 · PostgreSQL : localhost:5432


## Déploiement Kubernetes (bac à sable)

Prérequis : Docker Desktop, `minikube`, `kubectl`, un fichier `.env` copié depuis `.env.example`.

```bash
# Cluster
minikube start --driver=docker --cpus=4 --memory=7000 --profile=collector
minikube addons enable ingress -p collector
minikube addons enable metrics-server -p collector

# Namespaces, secrets (lus dans .env), services
kubectl apply -f deploy/k8s/namespaces.yaml
./deploy/k8s/create-secrets.sh
kubectl apply -f deploy/k8s/auth/ -f deploy/k8s/messaging/

# Noms d'hôte (une seule fois)
echo "127.0.0.1 keycloak.collector.local rabbitmq.collector.local" | sudo tee -a /etc/hosts

# Tunnel 
minikube tunnel -p collector
```

Keycloak : http://keycloak.collector.local · RabbitMQ : http://rabbitmq.collector.local

Arrêt : `minikube stop -p collector` · Suppression : `minikube delete -p collector`