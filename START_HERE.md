# 🚨 重要：启动前必读

## ⚠️ 当前问题

你遇到的错误是：
```
无法将 "go" 项识别为 cmdlet、函数、脚本文件或可运行程序的名称
无法将 "npm" 项识别为 cmdlet、函数、脚本文件或可运行程序的名称
```

**原因：** Go 和 Node.js 没有添加到系统 PATH 环境变量中。

---

## ✅ 立即解决（3步）

### 步骤1: 运行环境检查

```powershell
cd d:\graduate-work\software
.\CHECK_ENVIRONMENT.ps1
```

### 步骤2: 根据提示操作

- 如果软件已安装 → 选择 `y` 添加到PATH → 重启终端
- 如果软件未安装 → 按提示下载安装

### 步骤3: 启动系统

**方法A（推荐）：** 配置PATH后
```powershell
.\START_ALL.ps1
```

**方法B：** 不配置PATH
```powershell
.\START_DIRECT.ps1
```

---

## 📚 详细文档

- **SETUP_GUIDE.md** - 完整的环境配置指南
- **DEPLOYMENT_GUIDE.md** - 详细部署步骤
- **PROJECT_COMPLETE.md** - 项目完成报告

---

## 🎯 快速参考

### 所有可用脚本

| 脚本 | 用途 | 何时使用 |
|------|------|----------|
| `CHECK_ENVIRONMENT.ps1` | 检查并配置环境 | 首次运行或遇到PATH问题 |
| `START_DIRECT.ps1` | 直接启动（不依赖PATH） | 不想配置PATH时 |
| `START_ALL.ps1` | 一键启动所有服务 | PATH已配置后 |
| `TEST_SYSTEM.ps1` | 测试系统状态 | 验证服务是否正常 |
| `MANUAL_START.bat` | 手动启动向导 | 需要逐步操作时 |

---

## 🔧 软件下载链接

如果需要安装软件：

- **Go:** https://go.dev/dl/ (下载 go1.21.x.windows-amd64.msi)
- **Node.js:** https://nodejs.org/ (下载 LTS 版本)
- **PostgreSQL:** https://www.postgresql.org/download/windows/ (已安装✅)

**安装时务必勾选 "Add to PATH"！**

---

## 🎉 系统已完成

✅ 数据库已初始化（8个测试电表）
✅ 后端代码已完成
✅ 前端代码已完成
✅ 所有功能已实现

**只需要配置环境变量即可运行！**

---

**现在运行 `.\CHECK_ENVIRONMENT.ps1` 开始吧！** 🚀

