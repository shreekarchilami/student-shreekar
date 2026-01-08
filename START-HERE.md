# ⚠️ SETUP REQUIRED - Getting Started

## 🔴 Current Status
Your system is missing the required software to run this application.

**Missing:**
- ❌ Node.js (Required for the application)
- ❌ Docker Desktop (Required for monitoring stack)

## 🎯 Choose Your Setup Path

### Path 1: Full Setup (App + Monitoring) ⭐ Recommended

This gives you the complete experience with monitoring dashboards.

#### Step 1: Install Node.js
1. Go to: https://nodejs.org/
2. Download the **LTS version** (v18.x or v20.x)
3. Run the installer
4. Keep all default options
5. Restart PowerShell after installation

**Verify:**
```powershell
node --version
npm --version
```

#### Step 2: Install Docker Desktop
1. Go to: https://www.docker.com/products/docker-desktop/
2. Download Docker Desktop for Windows
3. Run the installer
4. Choose "Use WSL 2" when prompted
5. Restart your computer
6. Launch Docker Desktop from Start Menu

**Verify:**
```powershell
docker --version
docker-compose --version
```

#### Step 3: Start Everything
```powershell
# Install app dependencies
npm install

# Start with monitoring
.\start-monitoring.ps1
```

**Access:**
- App: http://localhost:3000
- Monitoring: http://localhost:3001 (Grafana)

---

### Path 2: Quick Start (App Only) 🚀 Fastest

Just run the application without monitoring.

#### Step 1: Install Node.js
1. Go to: https://nodejs.org/
2. Download the **LTS version**
3. Run the installer
4. Restart PowerShell

#### Step 2: Run the App
```powershell
# Install dependencies
npm install

# Start the server
npm start
```

**Access:**
- App: http://localhost:3000
- No monitoring dashboards

---

## 📦 Installation Links

| Software | Download Link | Required For |
|----------|---------------|--------------|
| **Node.js** | https://nodejs.org/ | Running the app |
| **Docker Desktop** | https://www.docker.com/products/docker-desktop/ | Monitoring (optional) |

## ✅ Quick Start After Installation

### If you installed both Node.js and Docker:
```powershell
# 1. Install dependencies
npm install

# 2. Start everything with monitoring
.\start-monitoring.ps1

# 3. Open your browser
# - App: http://localhost:3000
# - Grafana: http://localhost:3001 (login: admin/admin)
```

### If you installed only Node.js:
```powershell
# 1. Install dependencies
npm install

# 2. Start the app
npm start

# 3. Open your browser
# - App: http://localhost:3000
```

## 🐛 Verification Commands

After installing, verify everything works:

```powershell
# Check Node.js
node --version          # Should show v18.x.x or v20.x.x
npm --version           # Should show 9.x.x or 10.x.x

# Check Docker (if installed)
docker --version        # Should show version 24.x.x or higher
docker info             # Should show server info

# Check if services are running
npm start               # Should start server on port 3000
```

## 💡 What Each Tool Does

**Node.js**
- Runs your JavaScript application
- Required to start the server
- Includes npm (package manager)

**Docker Desktop**
- Containerizes your application
- Runs monitoring stack (cAdvisor, Prometheus, Grafana)
- Makes deployment easier
- Optional for development

## 🎓 Installation Help

### Node.js Installation Steps (Detailed)
1. Visit https://nodejs.org/
2. Click the big green "LTS" button (recommended)
3. Download the `.msi` file
4. Run the installer:
   - Click "Next"
   - Accept license
   - Keep default installation path
   - Keep "Add to PATH" checked ✓
   - Click "Install"
   - Wait 2-3 minutes
5. Close and reopen PowerShell
6. Test: `node --version`

### Docker Desktop Installation Steps (Detailed)
1. Visit https://www.docker.com/products/docker-desktop/
2. Click "Download for Windows"
3. Run `Docker Desktop Installer.exe`:
   - Check "Use WSL 2 instead of Hyper-V" ✓
   - Uncheck "Send usage statistics" (optional)
   - Click "OK"
   - Wait 5-10 minutes
4. Restart computer when prompted
5. Launch Docker Desktop:
   - Open from Start Menu
   - Accept service agreement
   - Wait for green "running" indicator
6. Test: `docker --version`

## 🔧 Common Installation Issues

### Issue: "Node is not recognized"
**Solution:** 
1. Restart PowerShell
2. If still not working, reinstall Node.js
3. Make sure "Add to PATH" is checked during installation

### Issue: "Docker requires WSL 2"
**Solution:**
1. Open PowerShell as Administrator
2. Run: `wsl --install`
3. Restart computer

### Issue: "Virtualization is not enabled"
**Solution:**
1. Restart computer
2. Enter BIOS (press F2, F10, or Del during boot)
3. Find "Virtualization Technology" or "Intel VT-x"
4. Enable it
5. Save and exit BIOS

## 📞 Next Steps

1. **Install Node.js** (mandatory)
   - Download from: https://nodejs.org/
   - Choose LTS version
   
2. **Install Docker** (optional, for monitoring)
   - Download from: https://www.docker.com/products/docker-desktop/
   
3. **Come back and run:**
   ```powershell
   npm install
   npm start
   ```

4. **Open your browser:**
   - http://localhost:3000

---

**Quick Decision:** If you just want to test the app quickly, install Node.js only and run `npm start`. You can add Docker later for monitoring!
