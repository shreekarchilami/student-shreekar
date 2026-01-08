# 🐳 Docker Quick Start Guide

## Prerequisites
1. Install Docker Desktop for Windows from https://www.docker.com/products/docker-desktop/
2. Make sure Docker Desktop is running (check system tray)
3. Ensure your `.env` file has the correct MongoDB URI

## 🚀 Getting Started (3 Easy Steps)

### Option 1: Using PowerShell Script (Recommended)
```powershell
.\start-monitoring.ps1
```

### Option 2: Manual Start
```powershell
docker-compose up -d
```

That's it! All services will start automatically.

## 📊 What Gets Deployed

| Service | Port | Purpose |
|---------|------|---------|
| **Student App** | 3000 | Your main application |
| **cAdvisor** | 8080 | Container monitoring UI |
| **Prometheus** | 9090 | Metrics storage & queries |
| **Grafana** | 3001 | Beautiful dashboards |

## 🌐 Access Your Services

Open your browser and visit:

1. **Your App**: http://localhost:3000
   - Use the student registration system normally

2. **cAdvisor**: http://localhost:8080
   - Real-time container metrics
   - CPU, memory, network usage

3. **Prometheus**: http://localhost:9090
   - Metrics database
   - Try query: `container_memory_usage_bytes{name="student-reg-app"}`

4. **Grafana**: http://localhost:3001
   - Login: `admin` / `admin`
   - Pre-configured dashboard available
   - Beautiful visualizations

## 📈 Understanding the Monitoring Stack

### cAdvisor
- **What it does**: Collects real-time metrics from your Docker containers
- **What you see**: CPU, memory, network, filesystem usage
- **Use it for**: Quick checks on container health

### Prometheus
- **What it does**: Stores all metrics in a time-series database
- **What you see**: Query interface for metrics
- **Use it for**: Historical data analysis, custom queries

### Grafana
- **What it does**: Creates beautiful dashboards from Prometheus data
- **What you see**: Graphs, charts, gauges
- **Use it for**: Visual monitoring, alerts, dashboards

## 🛠️ Common Commands

### View All Containers
```powershell
docker-compose ps
```

### View Logs
```powershell
# All logs
docker-compose logs -f

# Just your app
docker-compose logs -f app

# Last 50 lines
docker-compose logs --tail=50 app
```

### Stop Everything
```powershell
.\stop-monitoring.ps1
# OR
docker-compose down
```

### Restart After Code Changes
```powershell
docker-compose up -d --build app
```

### Remove Everything (including data)
```powershell
docker-compose down -v
```

## 🎯 Monitoring Your App

### Check if Container is Healthy
1. Open cAdvisor: http://localhost:8080
2. Click on "Docker Containers"
3. Find "student-reg-app"
4. View real-time metrics

### View Metrics in Prometheus
1. Open Prometheus: http://localhost:9090
2. Click "Graph"
3. Try these queries:
   ```
   # CPU usage
   rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m])
   
   # Memory
   container_memory_usage_bytes{name="student-reg-app"}
   
   # Network RX
   rate(container_network_receive_bytes_total{name="student-reg-app"}[1m])
   ```

### View Dashboards in Grafana
1. Open Grafana: http://localhost:3001
2. Login with admin/admin
3. Go to Dashboards
4. Open "Student Registration App Monitoring"
5. See 4 panels:
   - CPU Usage %
   - Memory Usage
   - Network Traffic
   - Filesystem Usage

## 🔧 Customizing Grafana Dashboards

1. Login to Grafana
2. Click on the dashboard
3. Click the "Add panel" button
4. Choose "Add a new panel"
5. Select Prometheus as data source
6. Enter your PromQL query
7. Customize visualization
8. Click "Apply"

## 🐛 Troubleshooting

### Docker Desktop Not Running
**Problem**: `docker-compose` command fails
**Solution**: Start Docker Desktop from Start Menu

### Port Already in Use
**Problem**: Port 3000, 8080, 9090, or 3001 already in use
**Solution**: 
```powershell
# Find what's using the port
netstat -ano | findstr :3000

# Kill the process
taskkill /PID <process_id> /F

# OR change the port in docker-compose.yml
```

### Container Keeps Restarting
**Problem**: Container status shows "Restarting"
**Solution**:
```powershell
# Check logs
docker-compose logs app

# Common fix: Check .env file has correct MongoDB URI
```

### cAdvisor Not Working on Windows
**Note**: cAdvisor has limited functionality on Windows. This is normal.
**Alternative**: Use `docker stats` command or Prometheus/Grafana which work perfectly.

### Can't Access Grafana Dashboard
**Solution**:
1. Wait 30 seconds after starting (Grafana takes time to initialize)
2. Clear browser cache
3. Try incognito/private browsing mode
4. Check logs: `docker-compose logs grafana`

## 📚 Learn More

### Prometheus Queries (PromQL)
- Official docs: https://prometheus.io/docs/prometheus/latest/querying/basics/
- Example queries are in `prometheus.yml`

### Grafana Dashboards
- Pre-built dashboards: https://grafana.com/grafana/dashboards/
- Import ID: 14282 (for cAdvisor)

### Docker Best Practices
- Keep images small
- Use .dockerignore
- Don't run as root in production
- Use multi-stage builds for optimization

## 🔒 Production Checklist

Before deploying to production:

- [ ] Change Grafana admin password
- [ ] Set strong MongoDB credentials
- [ ] Use environment variables for secrets
- [ ] Enable HTTPS/SSL
- [ ] Set up backup for volumes
- [ ] Configure proper firewall rules
- [ ] Set up log rotation
- [ ] Configure Grafana alerts
- [ ] Use Docker secrets instead of .env
- [ ] Set resource limits in docker-compose.yml

## 🎉 You're All Set!

Your complete monitoring stack is ready:
- ✅ Application running in Docker
- ✅ cAdvisor collecting metrics
- ✅ Prometheus storing data
- ✅ Grafana visualizing everything

**Happy Monitoring! 📊**
