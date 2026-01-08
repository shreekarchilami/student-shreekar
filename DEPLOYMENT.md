# Docker Deployment with Monitoring

## 🚀 Quick Start

### Prerequisites
- Docker Desktop installed on Windows
- Docker Compose installed (comes with Docker Desktop)

### Step 1: Start All Services
```powershell
docker-compose up -d
```

This will start:
- **Student Registration App** on port 3000
- **cAdvisor** on port 8080
- **Prometheus** on port 9090
- **Grafana** on port 3001

### Step 2: Access the Services

| Service | URL | Description |
|---------|-----|-------------|
| **App** | http://localhost:3000 | Your student registration application |
| **cAdvisor** | http://localhost:8080 | Container resource usage and performance |
| **Prometheus** | http://localhost:9090 | Metrics database and query interface |
| **Grafana** | http://localhost:3001 | Visualization dashboards (admin/admin) |

## 📊 Monitoring Setup

### Grafana Dashboard
1. Open Grafana: http://localhost:3001
2. Login with:
   - Username: `admin`
   - Password: `admin`
3. The dashboard "Student Registration App Monitoring" is auto-provisioned
4. View metrics:
   - CPU Usage
   - Memory Usage
   - Network Traffic
   - Filesystem Usage

### Prometheus Queries
Access Prometheus at http://localhost:9090 and try these queries:
```
# Container CPU usage
rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m])

# Container memory
container_memory_usage_bytes{name="student-reg-app"}

# Network received
rate(container_network_receive_bytes_total{name="student-reg-app"}[1m])
```

### cAdvisor
Open http://localhost:8080 to see:
- Real-time container metrics
- Resource usage graphs
- Container details

## 🛠️ Docker Commands

### View running containers
```powershell
docker-compose ps
```

### View logs
```powershell
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f app
docker-compose logs -f prometheus
docker-compose logs -f grafana
```

### Stop all services
```powershell
docker-compose down
```

### Stop and remove volumes
```powershell
docker-compose down -v
```

### Rebuild the app
```powershell
docker-compose up -d --build app
```

### Restart a specific service
```powershell
docker-compose restart app
```

## 🔧 Configuration Files

- `Dockerfile` - App container configuration
- `docker-compose.yml` - Multi-container orchestration
- `prometheus.yml` - Prometheus scrape configuration
- `grafana/provisioning/` - Auto-provisioned datasources and dashboards

## 📈 Monitoring Features

### What cAdvisor Monitors:
- CPU usage per container
- Memory usage and limits
- Network I/O
- Filesystem usage
- Container metrics

### What Prometheus Does:
- Collects metrics from cAdvisor every 15 seconds
- Stores time-series data
- Provides query interface (PromQL)
- Powers Grafana dashboards

### What Grafana Provides:
- Visual dashboards
- Real-time graphs
- Alerts (can be configured)
- Historical data analysis

## 🔐 Security Notes

- Change Grafana admin password in production
- Don't commit `.env` file with sensitive data
- Use Docker secrets for production deployments
- Restrict port access in production

## 🐛 Troubleshooting

### Container won't start
```powershell
docker-compose logs app
```

### Check container status
```powershell
docker ps -a
```

### Remove and restart
```powershell
docker-compose down
docker-compose up -d
```

### Check network connectivity
```powershell
docker-compose exec app ping prometheus
```

## 📦 Production Deployment

For production, consider:
1. Use environment-specific `.env` files
2. Set up proper MongoDB connection string
3. Configure reverse proxy (nginx)
4. Enable HTTPS/SSL
5. Set up backup for Prometheus and Grafana data
6. Configure Grafana alerts
7. Use Docker Swarm or Kubernetes for orchestration

## 🔄 Updates

To update the application:
```powershell
# Pull latest code
git pull

# Rebuild and restart
docker-compose up -d --build app
```

## 📊 Metrics Retention

- Prometheus: Default 15 days (configurable in docker-compose.yml)
- Grafana: Data stored in Docker volume `grafana-data`

---

**Note:** Make sure Docker Desktop is running before executing any commands.
