# 🐳 Student Registration App - Docker Deployment

Complete Docker setup with monitoring using **cAdvisor**, **Prometheus**, and **Grafana**.

## 📁 Project Structure

```
student_reg/
├── 📄 Dockerfile                  # App container definition
├── 📄 docker-compose.yml          # Multi-container orchestration
├── 📄 .dockerignore              # Files to exclude from image
├── 📄 prometheus.yml             # Prometheus configuration
├── 📁 grafana/
│   └── 📁 provisioning/
│       ├── 📁 datasources/       # Auto-configure Prometheus
│       └── 📁 dashboards/        # Pre-built monitoring dashboard
├── 📄 start-monitoring.ps1       # Easy start script
├── 📄 stop-monitoring.ps1        # Easy stop script
├── 📄 DOCKER-QUICKSTART.md       # Quick start guide
├── 📄 DEPLOYMENT.md              # Detailed deployment docs
└── 📄 MONITORING-METRICS.md      # Metrics reference guide
```

## 🚀 Quick Start

### 1. Prerequisites
- Docker Desktop for Windows installed and running
- `.env` file with MongoDB connection string

### 2. Start Everything
```powershell
# Easy way
.\start-monitoring.ps1

# OR manual way
docker-compose up -d
```

### 3. Access Services
| Service | URL | Login |
|---------|-----|-------|
| **App** | http://localhost:3000 | - |
| **cAdvisor** | http://localhost:8080 | - |
| **Prometheus** | http://localhost:9090 | - |
| **Grafana** | http://localhost:3001 | admin/admin |

## 📊 Monitoring Stack

### Architecture
```
┌─────────────────┐
│  Student App    │ ← Your application
└────────┬────────┘
         │
┌────────▼────────┐
│    cAdvisor     │ ← Collects container metrics
└────────┬────────┘
         │
┌────────▼────────┐
│   Prometheus    │ ← Stores metrics (time-series DB)
└────────┬────────┘
         │
┌────────▼────────┐
│    Grafana      │ ← Visualizes data (dashboards)
└─────────────────┘
```

### What Each Component Does

**cAdvisor** (Container Advisor)
- Monitors Docker container resource usage
- Collects CPU, memory, network, disk metrics
- Provides real-time statistics
- Web UI at http://localhost:8080

**Prometheus**
- Time-series database for metrics
- Scrapes cAdvisor every 15 seconds
- Powerful query language (PromQL)
- Web UI at http://localhost:9090

**Grafana**
- Beautiful visualization dashboards
- Pre-configured with Prometheus data source
- Auto-loaded monitoring dashboard
- Web UI at http://localhost:3001

## 📈 Pre-configured Dashboard

The Grafana dashboard includes:
1. **CPU Usage** - Real-time CPU consumption
2. **Memory Usage** - RAM utilization over time
3. **Network Traffic** - RX/TX bytes per second
4. **Filesystem Usage** - Disk space consumption

Access it at: http://localhost:3001 → Dashboards → "Student Registration App Monitoring"

## 🛠️ Common Commands

```powershell
# Start all services
docker-compose up -d

# View logs
docker-compose logs -f app

# Stop all services
docker-compose down

# Rebuild and restart app
docker-compose up -d --build app

# Check container status
docker-compose ps

# Remove everything including volumes
docker-compose down -v
```

## 📚 Documentation

| Document | Description |
|----------|-------------|
| [DOCKER-QUICKSTART.md](DOCKER-QUICKSTART.md) | Complete beginner guide |
| [DEPLOYMENT.md](DEPLOYMENT.md) | Detailed deployment instructions |
| [MONITORING-METRICS.md](MONITORING-METRICS.md) | All available metrics and queries |

## 🔧 Configuration Files

### docker-compose.yml
Defines all four services:
- `app` - Your Node.js application
- `cadvisor` - Container metrics collector
- `prometheus` - Metrics storage
- `grafana` - Visualization

### prometheus.yml
Configures Prometheus to scrape:
- Itself (self-monitoring)
- cAdvisor metrics

### Grafana Provisioning
Auto-configures:
- Prometheus data source
- Monitoring dashboard
- No manual setup needed!

## 🎯 Monitoring Workflow

1. **Deploy**: `docker-compose up -d`
2. **Use App**: Visit http://localhost:3000
3. **Check Metrics**: 
   - Quick view: cAdvisor at http://localhost:8080
   - Raw data: Prometheus at http://localhost:9090
   - Dashboards: Grafana at http://localhost:3001
4. **Analyze**: Use Grafana dashboards to spot issues
5. **Alert**: (Optional) Configure alerts for critical metrics

## 🚨 Troubleshooting

### Docker not starting
```powershell
# Check Docker is running
docker info

# Start Docker Desktop from Start Menu
```

### Port conflicts
```powershell
# Check what's using a port
netstat -ano | findstr :3000

# Change port in docker-compose.yml if needed
```

### Can't access Grafana
- Wait 30 seconds after starting (initialization time)
- Clear browser cache
- Check logs: `docker-compose logs grafana`

### Container keeps restarting
```powershell
# Check logs for errors
docker-compose logs app

# Common fix: Verify MongoDB URI in .env
```

## 📊 Sample Prometheus Queries

Try these in Prometheus (http://localhost:9090):

```promql
# CPU usage percentage
rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m]) * 100

# Memory usage in MB
container_memory_usage_bytes{name="student-reg-app"} / 1024 / 1024

# Network receive rate
rate(container_network_receive_bytes_total{name="student-reg-app"}[1m])
```

## 🎓 Learning Resources

- **Docker**: https://docs.docker.com/
- **Prometheus**: https://prometheus.io/docs/
- **Grafana**: https://grafana.com/docs/
- **cAdvisor**: https://github.com/google/cadvisor

## 🔒 Production Considerations

Before going live:
- [ ] Change Grafana admin password
- [ ] Use Docker secrets for sensitive data
- [ ] Set up HTTPS/SSL
- [ ] Configure backup for Prometheus/Grafana volumes
- [ ] Set up proper logging
- [ ] Configure resource limits
- [ ] Set up alerts for critical metrics
- [ ] Use Docker Swarm or Kubernetes for HA

## 🎉 What You Get

✅ **Containerized Application** - Easy to deploy anywhere  
✅ **Real-time Monitoring** - See what's happening live  
✅ **Historical Data** - Track trends over time  
✅ **Beautiful Dashboards** - Professional visualizations  
✅ **Alert Capable** - Get notified of issues  
✅ **Production Ready** - Scale with confidence  

## 📞 Support

For issues or questions:
1. Check [DOCKER-QUICKSTART.md](DOCKER-QUICKSTART.md)
2. Review [DEPLOYMENT.md](DEPLOYMENT.md)
3. Check Docker/Prometheus/Grafana logs
4. Search official documentation

---

**Happy Dockerizing! 🐳**
