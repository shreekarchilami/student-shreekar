# 📊 Monitoring Metrics Reference

## Available Metrics from cAdvisor

### CPU Metrics
```promql
# CPU usage rate (percentage)
rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m]) * 100

# CPU system usage
rate(container_cpu_system_seconds_total{name="student-reg-app"}[1m])

# CPU user usage
rate(container_cpu_user_seconds_total{name="student-reg-app"}[1m])
```

### Memory Metrics
```promql
# Current memory usage in bytes
container_memory_usage_bytes{name="student-reg-app"}

# Memory usage in MB
container_memory_usage_bytes{name="student-reg-app"} / 1024 / 1024

# Memory working set
container_memory_working_set_bytes{name="student-reg-app"}

# Memory cache
container_memory_cache{name="student-reg-app"}

# Memory RSS
container_memory_rss{name="student-reg-app"}
```

### Network Metrics
```promql
# Network received bytes per second
rate(container_network_receive_bytes_total{name="student-reg-app"}[1m])

# Network transmitted bytes per second
rate(container_network_transmit_bytes_total{name="student-reg-app"}[1m])

# Network received packets
rate(container_network_receive_packets_total{name="student-reg-app"}[1m])

# Network transmitted packets
rate(container_network_transmit_packets_total{name="student-reg-app"}[1m])

# Network errors
rate(container_network_receive_errors_total{name="student-reg-app"}[1m])
rate(container_network_transmit_errors_total{name="student-reg-app"}[1m])
```

### Filesystem Metrics
```promql
# Filesystem usage in bytes
container_fs_usage_bytes{name="student-reg-app"}

# Filesystem limit
container_fs_limit_bytes{name="student-reg-app"}

# Filesystem reads
rate(container_fs_reads_bytes_total{name="student-reg-app"}[1m])

# Filesystem writes
rate(container_fs_writes_bytes_total{name="student-reg-app"}[1m])
```

## Useful Grafana Dashboard Queries

### Panel 1: CPU Usage Over Time
```promql
rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m]) * 100
```
- Visualization: Time series
- Unit: Percent (0-100)
- Description: Shows CPU usage percentage

### Panel 2: Memory Usage Over Time
```promql
container_memory_usage_bytes{name="student-reg-app"}
```
- Visualization: Time series
- Unit: Bytes
- Description: Shows memory consumption

### Panel 3: Network I/O
```promql
# Receive
rate(container_network_receive_bytes_total{name="student-reg-app"}[1m])

# Transmit
rate(container_network_transmit_bytes_total{name="student-reg-app"}[1m])
```
- Visualization: Time series (two lines)
- Unit: Bytes per second
- Legend: RX / TX

### Panel 4: Disk I/O
```promql
# Reads
rate(container_fs_reads_bytes_total{name="student-reg-app"}[1m])

# Writes
rate(container_fs_writes_bytes_total{name="student-reg-app"}[1m])
```
- Visualization: Time series
- Unit: Bytes per second

## Alert Examples

### High CPU Usage Alert
```yaml
alert: HighCPUUsage
expr: rate(container_cpu_usage_seconds_total{name="student-reg-app"}[5m]) > 0.8
for: 5m
labels:
  severity: warning
annotations:
  summary: "High CPU usage detected"
  description: "Container {{ $labels.name }} CPU usage is above 80%"
```

### High Memory Usage Alert
```yaml
alert: HighMemoryUsage
expr: container_memory_usage_bytes{name="student-reg-app"} / container_spec_memory_limit_bytes{name="student-reg-app"} > 0.9
for: 5m
labels:
  severity: critical
annotations:
  summary: "High memory usage detected"
  description: "Container {{ $labels.name }} memory usage is above 90%"
```

### Container Down Alert
```yaml
alert: ContainerDown
expr: absent(container_memory_usage_bytes{name="student-reg-app"})
for: 1m
labels:
  severity: critical
annotations:
  summary: "Container is down"
  description: "Student registration app container is not running"
```

## Monitoring Best Practices

### 1. Set Up Baselines
- Run your app normally for a day
- Note average CPU, memory, network usage
- Use these as baseline for alerts

### 2. Key Metrics to Watch
- **CPU**: Should stay below 70% normally
- **Memory**: Watch for memory leaks (constantly increasing)
- **Network**: Sudden spikes might indicate attacks
- **Errors**: Network errors should be near zero

### 3. Dashboard Organization
Create separate dashboards for:
- **Overview**: Key metrics at a glance
- **Performance**: Detailed CPU, memory, I/O
- **Network**: Network traffic analysis
- **Errors**: Error rates and logs

### 4. Retention Periods
- **Short-term** (1 hour): 10-second intervals
- **Medium-term** (1 day): 1-minute intervals
- **Long-term** (15 days): 5-minute intervals

## Common Patterns to Look For

### Memory Leak
**Pattern**: Memory usage steadily increases over time, never decreases
**Query**: 
```promql
container_memory_usage_bytes{name="student-reg-app"}
```
**Action**: Check application code, restart container

### CPU Spike
**Pattern**: Sudden increase in CPU usage
**Query**: 
```promql
rate(container_cpu_usage_seconds_total{name="student-reg-app"}[1m])
```
**Action**: Check application logs, investigate recent changes

### Network Saturation
**Pattern**: Network throughput hits ceiling
**Query**: 
```promql
rate(container_network_receive_bytes_total{name="student-reg-app"}[1m]) +
rate(container_network_transmit_bytes_total{name="student-reg-app"}[1m])
```
**Action**: Optimize data transfer, consider caching

## Advanced Queries

### Calculate Memory Usage Percentage
```promql
(container_memory_usage_bytes{name="student-reg-app"} / 
 container_spec_memory_limit_bytes{name="student-reg-app"}) * 100
```

### Network Total Throughput
```promql
(rate(container_network_receive_bytes_total{name="student-reg-app"}[1m]) +
 rate(container_network_transmit_bytes_total{name="student-reg-app"}[1m])) / 1024 / 1024
```
Result in MB/s

### Average Response Time (if you add custom metrics)
```promql
rate(http_request_duration_seconds_sum[5m]) / 
rate(http_request_duration_seconds_count[5m])
```

## Adding Custom Application Metrics

To add your own metrics, install `prom-client` in your Node.js app:

```bash
npm install prom-client
```

Then in your server.js:
```javascript
const promClient = require('prom-client');

// Create a Registry
const register = new promClient.Registry();

// Add default metrics
promClient.collectDefaultMetrics({ register });

// Custom counter
const httpRequestsTotal = new promClient.Counter({
  name: 'http_requests_total',
  help: 'Total number of HTTP requests',
  labelNames: ['method', 'route', 'status']
});
register.registerMetric(httpRequestsTotal);

// Expose metrics endpoint
app.get('/metrics', async (req, res) => {
  res.setHeader('Content-Type', register.contentType);
  res.send(await register.metrics());
});
```

Then update prometheus.yml to scrape your app:
```yaml
- job_name: 'student-app'
  static_configs:
    - targets: ['app:3000']
```

## Resources

- [Prometheus Query Basics](https://prometheus.io/docs/prometheus/latest/querying/basics/)
- [PromQL Functions](https://prometheus.io/docs/prometheus/latest/querying/functions/)
- [Grafana Dashboard Best Practices](https://grafana.com/docs/grafana/latest/best-practices/)
- [cAdvisor Metrics](https://github.com/google/cadvisor/blob/master/docs/storage/prometheus.md)
