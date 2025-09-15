# RabbitMQ High Availability Cluster

A production-ready RabbitMQ High Availability (HA) cluster setup using Docker Compose with Nginx load balancer.

## 🏗️ Architecture

- **3 RabbitMQ nodes**: `rabbitmqha1`, `rabbitmqha2`, `rabbitmqha3`
- **Nginx Load Balancer**: Routes traffic to RabbitMQ nodes
- **Persistent Storage**: Each node has dedicated volumes
- **Management UI**: Accessible through load balancer

## 📋 Prerequisites

- Docker Engine 20.10+
- Docker Compose 2.0+
- Bash shell

## 🚀 Quick Start

### 1. Start the Cluster

```bash
# Start all containers
docker compose up -d
```
```bash
# Create the cluster
bash entrypoint.sh
```

## 2. Verify Cluster Status

```bash
# Check cluster status
docker exec -it rabbitmqha1 rabbitmqctl cluster_status

# Check node status
docker exec -it rabbitmqha1 rabbitmqctl node_health_check
```

## 3. Access Services

- Management UI: http://localhost:15672
- Username: guest
- Password: guest

## Verify Cluster Health

```bash
# Check cluster status
docker exec -it rabbitmqha1 rabbitmqctl cluster_status

# List all nodes
docker exec -it rabbitmqha1 rabbitmqctl list_nodes

# Check queue policies
docker exec -it rabbitmqha1 rabbitmqctl list_policies
```

## 🧹 Cleanup and Removal Stop and Remove Containers

```bash
# Stop all containers
docker compose down

# Stop and remove containers with networks
docker compose down --remove-orphans

# Force stop containers
docker compose kill
```

## Remove Volumes ⚠️ (Data Loss Warning!)

```bash
# Remove all volumes (THIS WILL DELETE ALL DATA!)
docker compose down -v

# Or remove volumes manually
docker volume rm rabbitmq-ha_rabbitmqha1_data
docker volume rm rabbitmq-ha_rabbitmqha2_data
docker volume rm rabbitmq-ha_rabbitmqha3_data

# List all volumes
docker volume ls | grep rabbitmq-ha
```

