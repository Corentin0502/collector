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
