# 🚀 智能电表LCM系统 - 完整部署指南

## ✅ 系统已完成

数据库、后端、前端代码已全部创建完成！

---

## 📋 前置检查

### 1. 验证必需软件

打开PowerShell，运行以下命令：

```powershell
# 检查Go
go version

# 检查Node.js
node --version

# 检查npm
npm --version

# 检查PostgreSQL
psql --version
```

如果任何命令失败，请先安装对应软件。

---

## 🗄️ 步骤1: 初始化数据库

### 方法A: 使用脚本（推荐）

```bash
cd d:\graduate-work\software
MANUAL_START.bat
```

选择 "y" 初始化数据库。

### 方法B: 手动执行

```powershell
cd d:\graduate-work\software

# 设置密码环境变量
$env:PGPASSWORD='postgres'

# 删除旧数据库
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "DROP DATABASE IF EXISTS smart_meter_lcm"

# 创建新数据库
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d postgres -c "CREATE DATABASE smart_meter_lcm"

# 运行迁移脚本
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\001_init_schema.sql"

& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\migrations\002_lcm_schema.sql"

# 插入测试数据
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -f "database\seeds\002_lcm_seed_data.sql"
```

### 验证数据库

```powershell
$env:PGPASSWORD='postgres'
& "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -d smart_meter_lcm -c "SELECT COUNT(*) FROM meter_digital_twin;"
```

应该显示 8 条记录。

---

## 🔧 步骤2: 启动后端

### 打开新的终端窗口

```bash
cd d:\graduate-work\software\backend

# 安装依赖（首次运行）
go mod tidy

# 启动后端
go run cmd/main.go
```

### 验证后端

后端应该在 **http://localhost:8080** 启动。

在另一个终端测试：

```powershell
curl http://localhost:8080/health
```

或在浏览器访问：http://localhost:8080/health

---

## 🎨 步骤3: 启动前端

### 打开另一个新的终端窗口

```bash
cd d:\graduate-work\software\frontend

# 安装依赖（首次运行）
npm install

# 启动前端
npm run dev
```

### 验证前端

前端应该在 **http://localhost:5173** 启动。

浏览器会自动打开，或手动访问：http://localhost:5173

---

## 🧪 步骤4: 测试系统

### 运行自动测试脚本

```powershell
cd d:\graduate-work\software
.\TEST_SYSTEM.ps1
```

这会自动检查：
- ✅ 数据库连接
- ✅ 后端服务
- ✅ 前端服务
- ✅ API端点

### 手动测试

1. **访问系统**：http://localhost:5173

2. **登录**：
   - 用户名：`admin`
   - 密码：`admin123`

3. **测试功能**：
   - ✅ LCM仪表盘 - 查看统计数据
   - ✅ 数字孪生体 - 查看8个测试电表
   - ✅ RUL预警 - 查看预警信息
   - ✅ 维护决策 - 查看维护记录

---

## 📊 测试数据说明

系统预置了8个不同状态的电表：

| 电表编号 | 健康度 | RUL | 状态 | 说明 |
|----------|--------|-----|------|------|
| DT-2024-001 | 98.5% | 3285天 | 正常 | 新安装，健康 |
| DT-2024-002 | 97.2% | 3250天 | 正常 | 新安装，健康 |
| DT-2023-015 | 75.3% | 520天 | 关注 | 需要监控 |
| DT-2022-088 | 68.9% | 365天 | 关注 | 建议维护 |
| DT-2021-156 | 52.1% | 120天 | 严重 | 优先更换 |
| DT-2020-234 | 48.7% | 75天 | 严重 | 紧急更换 |
| DT-2014-567 | 82.5% | 1825天 | 正常 | 超期但健康 |
| DT-2025-003 | 99.8% | 3650天 | 正常 | 最新安装 |

---

## 🔍 故障排查

### 问题1: 数据库连接失败

**症状**：后端启动报错 "database connection failed"

**解决**：
1. 确认PostgreSQL服务正在运行
2. 检查数据库是否已创建：
   ```powershell
   $env:PGPASSWORD='postgres'
   & "C:\Program Files\PostgreSQL\16\bin\psql.exe" -h localhost -p 5432 -U postgres -l
   ```
3. 重新运行数据库初始化脚本

### 问题2: 后端编译错误

**症状**：`go run` 报错

**解决**：
1. 确认Go已正确安装：`go version`
2. 清理并重新安装依赖：
   ```bash
   cd backend
   go clean -modcache
   go mod tidy
   ```

### 问题3: 前端连接后端失败

**症状**：前端显示 "ECONNREFUSED" 错误

**解决**：
1. 确认后端正在运行（端口8080）
2. 检查后端日志是否有错误
3. 测试后端API：`curl http://localhost:8080/health`

### 问题4: 前端白屏

**症状**：浏览器显示空白页面

**解决**：
1. 打开浏览器开发者工具（F12）
2. 查看Console标签的错误信息
3. 确认前端已正确启动
4. 清除浏览器缓存（Ctrl+Shift+R）

### 问题5: npm install 失败

**症状**：依赖安装报错

**解决**：
```bash
cd frontend
rm -rf node_modules
rm package-lock.json
npm cache clean --force
npm install
```

---

## 🎯 API测试

### 使用PowerShell测试

```powershell
# 测试健康检查
Invoke-RestMethod -Uri "http://localhost:8080/health"

# 测试仪表盘
Invoke-RestMethod -Uri "http://localhost:8080/api/v1/dashboard/overview"

# 测试电表列表
Invoke-RestMethod -Uri "http://localhost:8080/api/v1/meters"

# 测试严重退化电表
Invoke-RestMethod -Uri "http://localhost:8080/api/v1/meters?status=critical"
```

### 使用curl测试

```bash
# 测试健康检查
curl http://localhost:8080/health

# 测试仪表盘
curl http://localhost:8080/api/v1/dashboard/overview

# 测试电表列表
curl http://localhost:8080/api/v1/meters
```

---

## 📁 项目结构

```
software/
├── backend/                 # Go后端
│   ├── cmd/main.go         # 主程序
│   ├── internal/api/       # API路由
│   └── pkg/database/       # 数据库连接
├── frontend/               # React前端
│   ├── src/
│   │   ├── pages/         # 页面组件
│   │   ├── components/    # 通用组件
│   │   └── services/      # API服务
│   └── package.json
├── database/              # 数据库脚本
│   ├── migrations/        # 迁移脚本
│   └── seeds/            # 测试数据
├── MANUAL_START.bat       # 手动启动脚本
├── TEST_SYSTEM.ps1        # 测试脚本
└── README.md             # 项目文档
```

---

## 🎓 使用场景

### 场景1: 识别严重退化电表

1. 登录系统
2. 点击"数字孪生体"
3. 筛选状态：选择"严重退化"
4. 查看 DT-2021-156 和 DT-2020-234
5. 这些电表健康度<55%，RUL<120天，应优先更换

### 场景2: 发现超期服役的好表

1. 查看电表 DT-2014-567
2. 安装日期：2014年（已运行11年）
3. 但健康度82.5%，RUL还有1825天
4. 决策：延长使用，避免浪费

### 场景3: 查看RUL预警

1. 点击"RUL预警"
2. 查看按优先级排序的告警
3. 严重告警需要立即处理
4. 查看建议操作

---

## 📞 技术支持

如遇问题：

1. 运行测试脚本：`.\TEST_SYSTEM.ps1`
2. 查看后端日志
3. 查看浏览器控制台（F12）
4. 检查数据库连接

---

## ✅ 完成检查清单

- [ ] PostgreSQL已安装并运行
- [ ] Go已安装（go version可用）
- [ ] Node.js已安装（node --version可用）
- [ ] 数据库已初始化（8个电表）
- [ ] 后端已启动（端口8080）
- [ ] 前端已启动（端口5173）
- [ ] 可以登录系统
- [ ] 可以查看仪表盘
- [ ] 可以查看电表列表
- [ ] API测试通过

---

## 🎉 开始使用

一切就绪后：

1. 访问：http://localhost:5173
2. 登录：admin / admin123
3. 探索智能电表全生命周期管理系统！

**祝您使用愉快！** 🚀
