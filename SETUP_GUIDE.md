# ⚠️ 环境配置问题解决方案

## 🔍 问题诊断

根据你的截图，问题是：
- ❌ `go` 命令找不到 (CommandNotFoundException)
- ❌ `npm` 命令找不到 (CommandNotFoundException)

**原因：** Go 和 Node.js 没有添加到系统 PATH 环境变量中。

---

## 🔧 解决方案（3选1）

### 方案1: 运行环境检查脚本（推荐）

```powershell
cd d:\graduate-work\software
.\CHECK_ENVIRONMENT.ps1
```

这个脚本会：
1. 自动查找 Go 和 Node.js 的安装位置
2. 询问是否添加到 PATH
3. 自动配置环境变量

**优点：** 一劳永逸，配置后可以在任何地方使用 `go` 和 `npm` 命令

---

### 方案2: 使用直接启动脚本（无需配置PATH）

```powershell
cd d:\graduate-work\software
.\START_DIRECT.ps1
```

这个脚本会：
1. 自动查找 Go 和 Node.js 的完整路径
2. 使用完整路径启动服务
3. 不需要修改 PATH

**优点：** 无需配置，立即可用

---

### 方案3: 手动安装软件（如果软件未安装）

#### 1. 安装 Go

1. 访问：https://go.dev/dl/
2. 下载：`go1.21.x.windows-amd64.msi`
3. 运行安装程序
4. **重要：** 安装时勾选 "Add to PATH"

#### 2. 安装 Node.js

1. 访问：https://nodejs.org/
2. 下载：`node-v18.x.x-x64.msi` (LTS版本)
3. 运行安装程序
4. **重要：** 安装时勾选 "Add to PATH"

#### 3. 验证安装

打开**新的** PowerShell 窗口：

```powershell
go version
node --version
npm --version
```

如果都能显示版本号，说明安装成功。

---

## 🚀 快速开始

### 如果软件已安装但PATH未配置

```powershell
# 步骤1: 检查并配置环境
cd d:\graduate-work\software
.\CHECK_ENVIRONMENT.ps1

# 步骤2: 关闭当前终端，打开新终端

# 步骤3: 启动系统
cd d:\graduate-work\software
.\START_ALL.ps1
```

### 如果不想配置PATH

```powershell
# 直接启动（使用完整路径）
cd d:\graduate-work\software
.\START_DIRECT.ps1
```

---

## 📋 完整步骤（从零开始）

### 第一步：检查软件是否已安装

```powershell
cd d:\graduate-work\software
.\CHECK_ENVIRONMENT.ps1
```

### 第二步：根据检查结果

**情况A：软件已安装**
- 脚本会询问是否添加到PATH
- 选择 `y` 自动配置
- 关闭终端，打开新终端
- 运行 `.\START_ALL.ps1`

**情况B：软件未安装**
- 按照脚本提示的链接下载安装
- 安装时勾选 "Add to PATH"
- 安装完成后重新运行 `.\CHECK_ENVIRONMENT.ps1`

**情况C：不想配置PATH**
- 直接运行 `.\START_DIRECT.ps1`
- 脚本会自动找到软件并启动

### 第三步：访问系统

1. 等待10-15秒让服务启动
2. 浏览器打开：http://localhost:5173
3. 登录：
   - 用户名：`admin`
   - 密码：`admin123`

---

## 🎯 推荐流程

```
1. 运行 CHECK_ENVIRONMENT.ps1
   ↓
2. 如果软件已安装 → 选择添加到PATH → 重启终端 → START_ALL.ps1
   ↓
3. 如果软件未安装 → 下载安装 → 重新运行步骤1
   ↓
4. 如果不想配置 → 直接运行 START_DIRECT.ps1
```

---

## 🔍 故障排查

### 问题1: CHECK_ENVIRONMENT.ps1 找不到软件

**解决：** 软件可能安装在非标准位置

手动查找：
```powershell
# 查找Go
Get-ChildItem -Path "C:\" -Filter "go.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object FullName

# 查找Node
Get-ChildItem -Path "C:\" -Filter "node.exe" -Recurse -ErrorAction SilentlyContinue | Select-Object FullName
```

### 问题2: 添加到PATH后仍然找不到命令

**解决：** 需要重启终端

1. 关闭所有 PowerShell 窗口
2. 打开新的 PowerShell
3. 测试：`go version` 和 `npm --version`

### 问题3: START_DIRECT.ps1 也找不到软件

**解决：** 软件确实没有安装

请按照"方案3"手动安装 Go 和 Node.js

---

## 📞 需要帮助？

如果以上方案都不行，请提供以下信息：

1. 运行 `CHECK_ENVIRONMENT.ps1` 的输出
2. Go 和 Node.js 的安装路径
3. 系统版本（Windows 10/11）

---

## ✅ 成功标志

当你看到以下内容时，说明成功了：

1. 两个新的 PowerShell 窗口打开
2. 一个显示 "Backend starting on http://localhost:8080"
3. 另一个显示 "Frontend starting on http://localhost:5173"
4. 浏览器可以访问 http://localhost:5173
5. 可以看到登录页面

---

**现在运行 `.\CHECK_ENVIRONMENT.ps1` 开始配置吧！** 🚀

