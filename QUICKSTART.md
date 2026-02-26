# ⚡ 快速启动指南

## 🎯 5分钟快速启动

### 前提条件

✅ Go 1.21+ 已安装并在PATH中  
✅ Node.js 18+ 已安装  
✅ PostgreSQL 16+ 已安装并在PATH中  

### 快速检查

```bash
go version
node --version
psql --version
```

如果任何命令找不到，请先参考 [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) 安装。

---

## 🚀 启动步骤

### 步骤1: 进入项目目录

```bash
cd d:\graduate-work\software
```

### 步骤2: 初始化数据库（首次运行）

```bash
scripts\init-db.bat
```

### 步骤3: 安装后端依赖

```bash
cd backend
go mod download
```

### 步骤4: 安装前端依赖

```bash
cd ..\frontend
npm install
```

### 步骤5: 启动系统

**使用启动脚本（推荐）：**

```bash
cd ..
START.bat
```

选择 `5` - 启动所有服务

**或手动启动：**

终端1 - 启动后端：
```bash
cd backend
go run cmd/main.go
```

终端2 - 启动前端：
```bash
cd frontend
npm run dev
```

### 步骤6: 访问系统

浏览器打开：http://localhost:5173

**登录账号：**
- 用户名：`admin`
- 密码：`admin123`

---

## 📊 系统功能

登录后可以使用：

1. **仪表盘** - 查看系统概览和统计数据
2. **智能电表** - 管理电表设备信息
3. **维护管理** - 查看和创建维护计划
4. **告警管理** - 监控和处理系统告警

---

## 🔧 故障排查

### Go命令找不到

```powershell
# 以管理员身份运行PowerShell
$goPath = "D:\Program Files\Go\bin"
[Environment]::SetEnvironmentVariable("Path", [Environment]::GetEnvironmentVariable("Path", "Machine") + ";$goPath", "Machine")
```

**重启所有终端窗口！**

### PostgreSQL连接失败

```bash
# 检查服务
sc query | findstr postgres

# 启动服务
net start postgresql-x64-16
```

### 前端依赖安装慢

```bash
npm config set registry https://registry.npmmirror.com
npm install
```

---

## 📚 更多文档

- [README.md](README.md) - 项目介绍
- [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) - 详细部署指南
- [API文档](docs/api/) - API接口文档

---

## 🎉 开始使用

现在你可以：

1. ✅ 查看仪表盘数据
2. ✅ 浏览电表列表
3. ✅ 创建维护计划
4. ✅ 查看告警信息

**祝您使用愉快！**


