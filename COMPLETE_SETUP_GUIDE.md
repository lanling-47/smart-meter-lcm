# 🔧 完整环境配置指南

## 当前问题诊断

根据错误信息：
1. ❌ Go语言未安装 - 后端无法启动
2. ❌ 前端服务未启动 - localhost:5173 连接被拒绝

---

## 解决方案

### 步骤1: 安装Go语言

#### 方法A: 使用winget（推荐）

在PowerShell中运行（**以管理员身份**）：

```powershell
winget install GoLang.Go
```

#### 方法B: 手动下载

1. 访问：https://golang.org/dl/
2. 下载Windows安装包（推荐1.21或更高版本）
3. 运行安装程序
4. 安装路径通常是：`C:\Program Files\Go`

#### 验证安装

**关闭所有终端，重新打开**，然后运行：

```powershell
go version
```

应该看到：`go version go1.21.x windows/amd64`

#### 配置Go代理（可选，加速下载）

```powershell
go env -w GOPROXY=https://goproxy.cn,direct
go env -w GO111MODULE=on
```

---

### 步骤2: 检查Node.js

```powershell
node --version
npm --version
```

如果未安装，运行：

```powershell
winget install OpenJS.NodeJS
```

---

### 步骤3: 检查PostgreSQL

```powershell
psql --version
```

如果未安装或不在PATH中，参考之前的PostgreSQL安装指南。

---

## 🚀 完整安装流程

### 一键安装所有依赖

在PowerShell中运行（**以管理员身份**）：

```powershell
# 1. 安装Go
Write-Host "Installing Go..." -ForegroundColor Yellow
winget install GoLang.Go

# 2. 安装Node.js（如果未安装）
Write-Host "Installing Node.js..." -ForegroundColor Yellow
winget install OpenJS.NodeJS

# 3. 安装PostgreSQL（如果未安装）
Write-Host "Installing PostgreSQL..." -ForegroundColor Yellow
winget install PostgreSQL.PostgreSQL.16

Write-Host "Installation completed!" -ForegroundColor Green
Write-Host "Please close all terminals and open a new one" -ForegroundColor Yellow
```

---

## ✅ 验证所有环境

创建一个验证脚本，运行以下命令：

```powershell
Write-Host "=== Environment Check ===" -ForegroundColor Cyan
Write-Host ""

# Check Go
Write-Host "Checking Go..." -ForegroundColor Yellow
try {
    $goVersion = go version
    Write-Host "[OK] $goVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Go not installed" -ForegroundColor Red
}

# Check Node.js
Write-Host "`nChecking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "[OK] Node.js $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] Node.js not installed" -ForegroundColor Red
}

# Check npm
Write-Host "`nChecking npm..." -ForegroundColor Yellow
try {
    $npmVersion = npm --version
    Write-Host "[OK] npm $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] npm not installed" -ForegroundColor Red
}

# Check PostgreSQL
Write-Host "`nChecking PostgreSQL..." -ForegroundColor Yellow
try {
    $psqlVersion = psql --version
    Write-Host "[OK] $psqlVersion" -ForegroundColor Green
} catch {
    Write-Host "[ERROR] PostgreSQL not installed or not in PATH" -ForegroundColor Red
}

# Check PostgreSQL service
Write-Host "`nChecking PostgreSQL service..." -ForegroundColor Yellow
$pgService = Get-Service | Where-Object {$_.Name -like "*postgres*"}
if ($pgService) {
    Write-Host "[OK] PostgreSQL service: $($pgService.Status)" -ForegroundColor Green
} else {
    Write-Host "[ERROR] PostgreSQL service not found" -ForegroundColor Red
}

Write-Host "`n=== Check Complete ===" -ForegroundColor Cyan
```

---

## 📋 安装后的配置

### 1. 初始化后端依赖

```powershell
cd d:\graduate-work\software\backend
go mod download
go mod tidy
```

### 2. 初始化前端依赖

```powershell
cd d:\graduate-work\software\frontend
npm install
```

### 3. 初始化数据库

```powershell
cd d:\graduate-work\software
.\scripts\init-db.bat
```

---

## 🎯 完整启动流程

### 步骤1: 安装所有依赖

```powershell
# 以管理员身份运行PowerShell
winget install GoLang.Go
winget install OpenJS.NodeJS
winget install PostgreSQL.PostgreSQL.16
```

### 步骤2: 添加PostgreSQL到PATH

```powershell
$pgPath = "C:\Program Files\PostgreSQL\16\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
[Environment]::SetEnvironmentVariable("Path", "$currentPath;$pgPath", "Machine")
```

### 步骤3: 重启终端

**关闭所有终端窗口，重新打开**

### 步骤4: 验证环境

```powershell
go version
node --version
npm --version
psql --version
```

### 步骤5: 初始化项目

```powershell
cd d:\graduate-work\software

# 初始化后端依赖
cd backend
go mod download

# 初始化前端依赖
cd ..\frontend
npm install

# 初始化数据库
cd ..
.\scripts\init-db.bat
```

### 步骤6: 启动系统

```powershell
cd d:\graduate-work\software
.\START.bat
```

选择 `5` - Start All Services

### 步骤7: 访问系统

浏览器打开：http://localhost:5173

登录：
- 用户名：`admin`
- 密码：`admin123`

---

## 🐛 常见问题

### Q: Go安装后仍然找不到？

**A:** 重启终端，或手动添加到PATH：

```powershell
$goPath = "C:\Program Files\Go\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
[Environment]::SetEnvironmentVariable("Path", "$currentPath;$goPath", "Machine")
```

### Q: npm install 很慢？

**A:** 使用国内镜像：

```powershell
npm config set registry https://registry.npmmirror.com
```

### Q: go mod download 失败？

**A:** 配置Go代理：

```powershell
go env -w GOPROXY=https://goproxy.cn,direct
```

### Q: 后端启动报错？

**A:** 检查：
1. 数据库是否初始化
2. PostgreSQL服务是否运行
3. 配置文件是否正确

### Q: 前端无法连接后端？

**A:** 检查：
1. 后端是否成功启动（访问 http://localhost:8080/health）
2. CORS配置是否正确
3. 防火墙是否阻止

---

## 📞 需要帮助？

如果遇到问题，请提供以下信息：

1. 运行环境检查脚本的输出
2. 具体错误信息
3. 操作系统版本

---

## ✅ 快速检查清单

安装完成后，确认以下项目：

- [ ] Go已安装并可用（`go version`）
- [ ] Node.js已安装并可用（`node --version`）
- [ ] npm已安装并可用（`npm --version`）
- [ ] PostgreSQL已安装并可用（`psql --version`）
- [ ] PostgreSQL服务正在运行
- [ ] 后端依赖已下载（`go mod download`）
- [ ] 前端依赖已安装（`npm install`）
- [ ] 数据库已初始化（`init-db.bat`）

全部完成后，就可以启动系统了！🚀


