# 🚀 智能电表LCM系统 - 启动指南

## ⚠️ 如果bat文件闪退

bat文件闪退通常是因为：
1. 不在正确的目录运行
2. 缺少必要的软件（Go/npm）
3. 脚本执行太快

---

## ✅ 解决方案

### 方法1: 使用最简单的脚本（推荐）

双击运行：
```
START_SIMPLE.bat
```

这个脚本会：
- ✅ 检查目录是否正确
- ✅ 显示详细的启动信息
- ✅ 不会闪退（有暂停）
- ✅ 自动打开浏览器

---

### 方法2: 先测试环境

双击运行：
```
QUICK_TEST.bat
```

这会测试：
- ✅ Go 是否可用
- ✅ npm 是否可用
- ✅ PostgreSQL 是否安装
- ✅ 后端是否运行
- ✅ 前端是否运行

**不会闪退，会等待你按键**

---

### 方法3: 在CMD中运行（最可靠）

1. 按 `Win + R`
2. 输入 `cmd` 回车
3. 运行以下命令：

```cmd
cd /d d:\graduate-work\software
START_SIMPLE.bat
```

这样即使出错也能看到错误信息。

---

## 📋 所有可用脚本

### 启动脚本

| 脚本 | 特点 | 推荐度 |
|------|------|--------|
| **START_SIMPLE.bat** | 最简单，不会闪退 | ⭐⭐⭐ |
| START_FIXED.bat | 智能检测 | ⭐⭐ |
| START.bat | 基础版本 | ⭐ |

### 测试脚本

| 脚本 | 功能 |
|------|------|
| **QUICK_TEST.bat** | 快速测试环境 |
| DIAGNOSE.bat | 完整诊断 |
| TEST.bat | 系统测试 |

### 单独启动

| 脚本 | 功能 |
|------|------|
| backend\START_BACKEND.bat | 只启动后端 |
| frontend\START_FRONTEND.bat | 只启动前端 |

---

## 🎯 推荐操作流程

### 步骤1: 测试环境

双击运行：
```
QUICK_TEST.bat
```

查看输出，确保：
- [OK] Go is available
- [OK] npm is available
- [OK] PostgreSQL found

### 步骤2: 启动系统

双击运行：
```
START_SIMPLE.bat
```

会打开2个窗口，**不要关闭它们**！

### 步骤3: 等待启动

等待10-15秒，让服务完全启动。

### 步骤4: 访问系统

浏览器会自动打开，或手动访问：
```
http://localhost:5173
```

登录：
- 用户名：`admin`
- 密码：`admin123`

---

## 🔧 如果仍然闪退

### 方法A: 在CMD中运行

```cmd
# 打开CMD（Win + R，输入cmd）
cd /d d:\graduate-work\software

# 运行测试
QUICK_TEST.bat

# 如果测试通过，运行启动脚本
START_SIMPLE.bat
```

### 方法B: 手动启动

**打开CMD窗口1（后端）：**
```cmd
cd /d d:\graduate-work\software\backend
go run cmd/main.go
```

**打开CMD窗口2（前端）：**
```cmd
cd /d d:\graduate-work\software\frontend
npm run dev
```

---

## 📊 成功标志

### 后端窗口应该显示：

```
Database connected successfully
Server starting on http://localhost:8080
[GIN-debug] Listening and serving HTTP on :8080
```

### 前端窗口应该显示：

```
VITE v5.x.x ready in xxx ms
➜  Local:   http://localhost:5173/
```

### 浏览器应该显示：

- 登录页面
- 可以输入用户名密码

---

## ⚠️ 常见错误

### 错误1: "Cannot find backend folder"

**原因：** 不在正确的目录

**解决：**
```cmd
cd /d d:\graduate-work\software
```

### 错误2: "Go not found"

**原因：** Go不在PATH中

**解决：** 在CMD中运行：
```cmd
# 如果Go安装在D盘，找到go.exe的位置
# 然后使用完整路径运行
d:\path\to\go\bin\go.exe run cmd/main.go
```

### 错误3: "npm not found"

**原因：** npm不在PATH中

**解决：** 在CMD中运行：
```cmd
# 找到npm的位置，使用完整路径
"C:\Program Files\nodejs\npm.cmd" run dev
```

---

## 🎯 最简单的方法

如果所有bat文件都闪退，使用这个方法：

### 1. 打开CMD

按 `Win + R`，输入 `cmd`，回车

### 2. 进入项目目录

```cmd
cd /d d:\graduate-work\software
```

### 3. 启动后端

```cmd
cd backend
go run cmd/main.go
```

**保持这个窗口打开！**

### 4. 打开新的CMD窗口

再次按 `Win + R`，输入 `cmd`，回车

### 5. 启动前端

```cmd
cd /d d:\graduate-work\software\frontend
npm run dev
```

**保持这个窗口打开！**

### 6. 访问系统

浏览器打开：http://localhost:5173

---

## 📚 详细文档

- **故障排查指南.md** - 详细的错误解决方案
- **最终使用指南.md** - 完整使用说明
- **DEPLOYMENT_GUIDE.md** - 部署指南

---

## 🎉 总结

**推荐操作：**

1. 双击 `QUICK_TEST.bat` 测试环境
2. 双击 `START_SIMPLE.bat` 启动系统
3. 访问 http://localhost:5173
4. 登录：admin / admin123

**如果bat文件闪退：**

1. 在CMD中运行脚本
2. 或者手动启动后端和前端

---

**现在试试 `START_SIMPLE.bat` 吧！** 🚀

