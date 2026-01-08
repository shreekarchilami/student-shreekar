# 🐳 Docker Setup Guide for Windows

## Current Issue
You're getting "This site can't be reached" because Docker is not installed on your system.

## Step-by-Step Installation

### 1️⃣ Check System Requirements

**For Windows 11 or Windows 10 (version 2004 or higher):**
- ✅ 64-bit processor
- ✅ 4GB RAM minimum (8GB recommended)
- ✅ Virtualization enabled in BIOS

**Check if virtualization is enabled:**
```powershell
Get-ComputerInfo | Select-Object -ExpandProperty HyperVRequirementVirtualizationFirmwareEnabled
```

If it returns `False`, you need to enable it in BIOS.

### 2️⃣ Install Docker Desktop

1. **Download**
   - Visit: https://www.docker.com/products/docker-desktop/
   - Click "Download for Windows"
   - Save the installer

2. **Install**
   - Run `Docker Desktop Installer.exe`
   - Check "Use WSL 2 instead of Hyper-V" (recommended)
   - Click "OK" to install
   - Wait for installation to complete (5-10 minutes)

3. **Restart**
   - Restart your computer when prompted

4. **First Launch**
   - Open Docker Desktop from Start Menu
   - Accept the Docker Subscription Service Agreement
   - Skip the tutorial (optional)
   - Wait for Docker to start (green icon in system tray)

### 3️⃣ Verify Installation

Open PowerShell and run:
```powershell
docker --version
docker-compose --version
docker info
```

You should see version information for each command.

### 4️⃣ Start Your Application

Once Docker is running, navigate to your project and run:
```powershell
cd c:\Users\Lenovo\OneDrive\Desktop\student_reg\student_reg
.\start-monitoring.ps1
```

## Alternative: Run Without Docker

If you can't install Docker, you can run the application directly:

### Option A: Local Development (No Monitoring)

1. **Ensure MongoDB is accessible**
   - Your `.env` already has MongoDB Atlas connection

2. **Install dependencies** (if not done):
   ```powershell
   npm install
   ```

3. **Start the server**:
   ```powershell
   npm start
   ```

4. **Access the app**:
   - Open browser: http://localhost:3000

### Option B: Use Node.js Only

The monitoring stack (cAdvisor, Prometheus, Grafana) requires Docker, but your main app doesn't:

```powershell
# Just run your Node.js app
npm start
```

Then access at http://localhost:3000

## Troubleshooting Docker Installation

### Issue: WSL 2 Installation Error
**Solution:**
1. Open PowerShell as Administrator
2. Run:
   ```powershell
   wsl --install
   ```
3. Restart computer

### Issue: Virtualization Not Enabled
**Solution:**
1. Restart computer
2. Enter BIOS (usually F2, F10, or Del during boot)
3. Find "Virtualization Technology" or "VT-x"
4. Enable it
5. Save and exit

### Issue: Hyper-V Not Available
**Solution:**
1. Open PowerShell as Administrator
2. Run:
   ```powershell
   Enable-WindowsOptionalFeature -Online -FeatureName Microsoft-Hyper-V -All
   ```
3. Restart computer

### Issue: Docker Desktop Won't Start
**Solutions:**
1. Check Task Manager - ensure no docker processes are running
2. Restart Docker Desktop
3. Reinstall Docker Desktop
4. Check Windows Updates

## Quick Decision Tree

```
Do you want monitoring (cAdvisor, Prometheus, Grafana)?
├── YES → Install Docker Desktop (follow steps above)
└── NO  → Just run: npm start (app works at localhost:3000)

Is Docker required for your deployment?
├── YES → Must install Docker Desktop
└── NO  → You can develop locally without Docker
```

## What Happens After Docker Installation

Once Docker is installed and running:

1. **Start all services**:
   ```powershell
   .\start-monitoring.ps1
   ```

2. **Access services**:
   - App: http://localhost:3000
   - cAdvisor: http://localhost:8080
   - Prometheus: http://localhost:9090
   - Grafana: http://localhost:3001

3. **View logs**:
   ```powershell
   docker-compose logs -f
   ```

## Need Help?

- Docker Desktop Docs: https://docs.docker.com/desktop/windows/install/
- WSL 2 Setup: https://docs.microsoft.com/en-us/windows/wsl/install
- Docker Forums: https://forums.docker.com/

---

**Current Status**: Docker is NOT installed. Choose your path above! 🚀
