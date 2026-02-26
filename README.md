# 智能电表全生命周期管理系统 (Smart Meter LCM)

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Go Version](https://img.shields.io/badge/Go-1.21+-00ADD8?logo=go)](https://golang.org/)
[![Node Version](https://img.shields.io/badge/Node-18+-339933?logo=node.js)](https://nodejs.org/)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-16-336791?logo=postgresql)](https://www.postgresql.org/)

基于数字孪生和AI预测的智能电表全生命周期管理系统，实现电表健康监控、RUL预测、预警管理和维护决策支持。

## 📋 目录

- [功能特性](#功能特性)
- [技术栈](#技术栈)
- [系统架构](#系统架构)
- [快速开始](#快速开始)
- [项目结构](#项目结构)
- [API文档](#api文档)
- [截图展示](#截图展示)
- [开发指南](#开发指南)
- [部署说明](#部署说明)
- [许可证](#许可证)

## ✨ 功能特性

### 🎯 核心功能

- **数字孪生体管理**
  - 电表全生命周期数据管理（CRUD）
  - 实时运行数据监控
  - 健康度评估与历史追踪
  - 多维度数据可视化

- **AI智能预测**
  - 基于LSTM的RUL（剩余使用寿命）预测
  - 单电表精准预测
  - 批量预测与分析
  - 多因素综合评估（误差率、温度、负载、校准次数等）

- **预警管理系统**
  - 多级预警（严重/高/中/低）
  - 智能预警推送
  - 预警确认与处理
  - 预警趋势分析

- **维护决策支持**
  - 维护历史记录
  - 成本效益分析
  - 更换建议列表
  - 优化建议生成

- **可视化仪表盘**
  - 实时统计概览
  - 健康度分布图
  - RUL统计分析
  - 预警趋势图表

## 🛠 技术栈

### 后端
- **语言**: Go 1.21+
- **框架**: Gin Web Framework
- **数据库**: PostgreSQL 16
- **ORM**: database/sql (标准库)

### 前端
- **框架**: React 18
- **构建工具**: Vite 5
- **UI组件**: Ant Design 5
- **路由**: React Router 6
- **HTTP客户端**: Axios
- **日期处理**: Day.js

### 开发工具
- **版本控制**: Git
- **包管理**: Go Modules, npm
- **代码编辑器**: VS Code / Cursor

## 🏗 系统架构

```
┌─────────────────────────────────────────────────────────┐
│                     前端 (React + Vite)                  │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐│
│  │ 仪表盘   │  │ 数字孪生 │  │ AI推理   │  │ 预警管理 ││
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘│
└─────────────────────────────────────────────────────────┘
                          ↓ HTTP/REST API
┌─────────────────────────────────────────────────────────┐
│                   后端 (Go + Gin)                        │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐│
│  │ 认证模块 │  │ 电表管理 │  │ AI预测   │  │ 预警模块 ││
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘│
└─────────────────────────────────────────────────────────┘
                          ↓ SQL
┌─────────────────────────────────────────────────────────┐
│                  数据库 (PostgreSQL)                     │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐│
│  │ 电表数据 │  │ 运行数据 │  │ 健康评估 │  │ 预警记录 ││
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘│
└─────────────────────────────────────────────────────────┘
```

## 🚀 快速开始

### 环境要求

- Go 1.21 或更高版本
- Node.js 18 或更高版本
- PostgreSQL 16
- Git

### 安装步骤

#### 1. 克隆仓库

```bash
git clone https://github.com/your-username/smart-meter-lcm.git
cd smart-meter-lcm
```

#### 2. 数据库初始化

```bash
# 创建数据库
psql -U postgres -c "CREATE DATABASE smart_meter_lcm;"

# 执行迁移脚本
psql -U postgres -d smart_meter_lcm -f database/migrations/001_init_schema.sql
psql -U postgres -d smart_meter_lcm -f database/migrations/002_lcm_schema.sql

# 导入测试数据
psql -U postgres -d smart_meter_lcm -f database/seeds/001_seed_data.sql
psql -U postgres -d smart_meter_lcm -f database/seeds/002_lcm_seed_data.sql
```

#### 3. 后端配置

```bash
cd backend

# 配置环境变量（可选）
# 复制 .env.example 到 .env 并修改配置
cp .env.example .env

# 安装依赖
go mod download

# 运行后端
go run cmd/main.go
```

后端将在 `http://localhost:8080` 启动

#### 4. 前端配置

```bash
cd frontend

# 安装依赖
npm install

# 运行前端
npm run dev
```

前端将在 `http://localhost:5173` 启动

#### 5. 访问系统

打开浏览器访问: `http://localhost:5173`

默认登录账号:
- 用户名: `admin`
- 密码: `admin123`

### 🎯 一键启动（Windows）

```bash
# 方式1: 英文版（推荐）
双击: START_EN.bat

# 方式2: 中文版
双击: 快速启动.bat

# 方式3: 重启系统（清理端口）
双击: RESTART.bat
```

## 📁 项目结构

```
smart-meter-lcm/
├── backend/                    # 后端代码
│   ├── cmd/
│   │   └── main.go            # 入口文件
│   ├── internal/
│   │   ├── api/               # API路由和处理器
│   │   │   └── lcm_routes.go
│   │   ├── config/            # 配置管理
│   │   ├── middleware/        # 中间件
│   │   └── models/            # 数据模型
│   ├── go.mod                 # Go依赖
│   └── go.sum
│
├── frontend/                   # 前端代码
│   ├── src/
│   │   ├── components/        # 公共组件
│   │   │   └── Layout/
│   │   ├── pages/             # 页面组件
│   │   │   ├── Login.jsx
│   │   │   ├── LCMDashboard.jsx
│   │   │   ├── DigitalTwinList.jsx
│   │   │   ├── MeterDetail.jsx
│   │   │   ├── MeterEdit.jsx
│   │   │   ├── AIInference.jsx
│   │   │   ├── AlertList.jsx
│   │   │   └── MaintenanceList.jsx
│   │   ├── services/          # API服务
│   │   │   └── axios.js
│   │   ├── App.jsx            # 根组件
│   │   └── main.jsx           # 入口文件
│   ├── package.json           # npm依赖
│   └── vite.config.js         # Vite配置
│
├── database/                   # 数据库脚本
│   ├── migrations/            # 迁移脚本
│   │   ├── 001_init_schema.sql
│   │   └── 002_lcm_schema.sql
│   └── seeds/                 # 测试数据
│       ├── 001_seed_data.sql
│       └── 002_lcm_seed_data.sql
│
├── docs/                       # 文档
│   ├── API.md                 # API文档
│   ├── DEPLOYMENT.md          # 部署指南
│   └── DEVELOPMENT.md         # 开发指南
│
├── scripts/                    # 启动脚本
│   ├── START_EN.bat           # Windows启动脚本
│   ├── 快速启动.bat
│   └── RESTART.bat
│
├── .gitignore                 # Git忽略文件
├── README.md                  # 项目说明
└── LICENSE                    # 许可证
```

## 📡 API文档

### 认证接口

```
POST   /api/v1/auth/login      # 用户登录
POST   /api/v1/auth/logout     # 用户登出
GET    /api/v1/auth/me         # 获取当前用户
```

### 电表管理

```
GET    /api/v1/meters           # 获取电表列表
GET    /api/v1/meters/:id       # 获取电表详情
POST   /api/v1/meters           # 创建电表
PUT    /api/v1/meters/:id       # 更新电表
DELETE /api/v1/meters/:id       # 删除电表
GET    /api/v1/meters/:id/runtime    # 获取运行数据
GET    /api/v1/meters/:id/health     # 获取健康历史
```

### AI推理预测

```
POST   /api/v1/ai/predict           # 单电表预测
POST   /api/v1/ai/batch-predict     # 批量预测
```

### 预警管理

```
GET    /api/v1/alerts           # 获取预警列表
GET    /api/v1/alerts/:id       # 获取预警详情
PUT    /api/v1/alerts/:id/acknowledge    # 确认预警
PUT    /api/v1/alerts/:id/resolve        # 解决预警
```

### 维护管理

```
GET    /api/v1/maintenance      # 获取维护记录
POST   /api/v1/maintenance      # 创建维护记录
PUT    /api/v1/maintenance/:id  # 更新维护记录
```

### 仪表盘统计

```
GET    /api/v1/dashboard/overview           # 概览统计
GET    /api/v1/dashboard/health-distribution # 健康度分布
GET    /api/v1/dashboard/rul-statistics      # RUL统计
GET    /api/v1/dashboard/alert-trends        # 预警趋势
```

详细API文档请查看: [API.md](docs/API.md)

## 📸 截图展示

### LCM仪表盘
![Dashboard](docs/images/dashboard.png)

### 数字孪生体管理
![Digital Twin](docs/images/digital-twin.png)

### AI推理预测
![AI Inference](docs/images/ai-inference.png)

### 电表详情页
![Meter Detail](docs/images/meter-detail.png)

## 👨‍💻 开发指南

### 后端开发

```bash
cd backend

# 运行开发服务器
go run cmd/main.go

# 运行测试
go test ./...

# 构建
go build -o smart-meter-lcm cmd/main.go
```

### 前端开发

```bash
cd frontend

# 运行开发服务器
npm run dev

# 构建生产版本
npm run build

# 预览生产版本
npm run preview
```

### 数据库迁移

```bash
# 创建新迁移
psql -U postgres -d smart_meter_lcm -f database/migrations/003_new_migration.sql

# 回滚（需要手动编写回滚脚本）
psql -U postgres -d smart_meter_lcm -f database/migrations/003_rollback.sql
```

## 🚢 部署说明

### Docker部署（推荐）

```bash
# 构建镜像
docker-compose build

# 启动服务
docker-compose up -d

# 查看日志
docker-compose logs -f
```

### 手动部署

详细部署指南请查看: [DEPLOYMENT.md](docs/DEPLOYMENT.md)

## 🧪 测试

### 后端测试

```bash
cd backend
go test ./... -v
```

### 前端测试

```bash
cd frontend
npm run test
```

## 📊 测试数据

系统预置了8个不同状态的测试电表:

| 电表编号 | 健康度 | RUL | 状态 |
|----------|--------|-----|------|
| DT-2024-001 | 98.5% | 3285天 | 正常 |
| DT-2024-002 | 97.2% | 3250天 | 正常 |
| DT-2023-015 | 75.3% | 520天 | 关注 |
| DT-2022-088 | 68.9% | 365天 | 关注 |
| DT-2021-156 | 52.1% | 120天 | 严重 |
| DT-2020-234 | 48.7% | 75天 | 严重 |
| DT-2014-567 | 82.5% | 1825天 | 正常 |
| DT-2025-003 | 99.8% | 3650天 | 正常 |

## 🤝 贡献指南

欢迎贡献代码！请遵循以下步骤:

1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启 Pull Request

## 📝 更新日志

### v1.0.0 (2026-02-22)

- ✅ 完整的电表数字孪生体管理（CRUD）
- ✅ AI智能RUL预测（单个/批量）
- ✅ 多级预警管理系统
- ✅ 维护决策支持
- ✅ 可视化仪表盘
- ✅ 用户认证与权限管理

## 📄 许可证

本项目采用 MIT 许可证 - 详见 [LICENSE](LICENSE) 文件

## 👥 作者

- **研究生课题项目** - [Your Name](https://github.com/your-username)

## 🙏 致谢

- [Ant Design](https://ant.design/) - UI组件库
- [Gin](https://gin-gonic.com/) - Go Web框架
- [React](https://react.dev/) - 前端框架
- [PostgreSQL](https://www.postgresql.org/) - 数据库

## 📧 联系方式

如有问题或建议，请通过以下方式联系:

- 提交 [Issue](https://github.com/your-username/smart-meter-lcm/issues)
- 发送邮件至: your.email@example.com

---

⭐ 如果这个项目对你有帮助，请给个Star！
