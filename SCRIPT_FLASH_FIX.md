# 🔧 脚本闪退问题解决方案

## 问题原因

批处理脚本闪退通常是因为：
1. 脚本执行太快
2. 遇到错误立即退出
3. 双击运行时窗口自动关闭

---

## 解决方案1: 在终端中运行（推荐）

### 方法A: 使用CMD

1. 按 `Win + R`
2. 输入 `cmd`，回车
3. 运行以下命令：

```cmd
cd /d d:\graduate-work\software
scripts\check-postgresql.bat
```

### 方法B: 使用PowerShell

1. 按 `Win + X`
2. 选择 "Windows PowerShell"
3. 运行以下命令：

```powershell
cd d:\graduate-work\software
.\scripts\check-postgresql.bat
```

---

## 解决方案2: 右键运行

1. **右键点击** `check-postgresql.bat`
2. 选择 **"编辑"** 查看内容
3. 或选择 **"以管理员身份运行"**

---

## 解决方案3: 手动检查PostgreSQL

### 步骤1: 检查PostgreSQL是否安装

在终端中运行：

```cmd
dir "C:\Program Files\PostgreSQL" /b
```

如果看到版本号（如 16, 17），说明已安装。

### 步骤2: 检查psql命令

```cmd
"C:\Program Files\PostgreSQL\16\bin\psql.exe" --version
```

如果显示版本号，说明PostgreSQL已安装。

### 步骤3: 手动添加到PATH

**方法A: 使用PowerShell（以管理员身份）**

```powershell
$pgPath = "C:\Program Files\PostgreSQL\16\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
[Environment]::SetEnvironmentVariable("Path", "$currentPath;$pgPath", "Machine")
```

**方法B: 使用图形界面**

1. 按 `Win + R`，输入 `sysdm.cpl`，回车
2. 点击 "高级" 标签
3. 点击 "环境变量"
4. 在 "系统变量" 中找到 "Path"，双击
5. 点击 "新建"
6. 输入：`C:\Program Files\PostgreSQL\16\bin`
7. 点击 "确定" 保存
8. **重启所有终端窗口**

### 步骤4: 验证

重新打开终端，运行：

```cmd
psql --version
```

应该看到：`psql (PostgreSQL) 16.x`

---

## 解决方案4: 使用START菜单

不要单独运行检查脚本，直接使用主启动脚本：

```
双击: START.bat
```

这个脚本不会闪退，会显示菜单。

---

## 快速诊断命令

在CMD或PowerShell中运行以下命令：

```cmd
REM 检查PostgreSQL安装
dir "C:\Program Files\PostgreSQL" /b

REM 检查psql命令
where psql

REM 测试psql（如果已在PATH中）
psql --version

REM 检查PostgreSQL服务
sc query | findstr postgres

REM 检查端口5432
netstat -ano | findstr :5432
```

---

## 完整的手动操作流程

### 1. 打开CMD

按 `Win + R`，输入 `cmd`，回车

### 2. 进入项目目录

```cmd
cd /d d:\graduate-work\software
```

### 3. 检查PostgreSQL

```cmd
dir "C:\Program Files\PostgreSQL" /b
```

### 4. 如果PostgreSQL已安装，添加到PATH

```cmd
setx PATH "%PATH%;C:\Program Files\PostgreSQL\16\bin" /M
```

**注意：** 这需要管理员权限

### 5. 重启终端并验证

```cmd
psql --version
```

### 6. 初始化数据库

```cmd
cd /d d:\graduate-work\software
scripts\init-db.bat
```

---

## 如果PostgreSQL未安装

### 使用winget安装

在PowerShell中（以管理员身份）：

```powershell
winget install PostgreSQL.PostgreSQL.16
```

### 或手动下载

访问：https://www.postgresql.org/download/windows/

下载并安装，设置密码为：`postgres`

---

## 推荐的启动流程

不要单独运行各个脚本，使用主启动脚本：

### 1. 双击 START.bat

```
d:\graduate-work\software\START.bat
```

### 2. 如果提示PostgreSQL未安装

按照提示安装PostgreSQL

### 3. 如果提示psql未找到

运行：`scripts\add-postgresql-to-path.bat`

### 4. 重启终端后重新运行

```
START.bat
```

---

## 常见错误信息

### "psql不是内部或外部命令"

**解决：** PostgreSQL未添加到PATH
- 运行 `add-postgresql-to-path.bat`
- 或手动添加到系统PATH

### "无法连接到数据库"

**解决：** PostgreSQL服务未启动
```cmd
net start postgresql-x64-16
```

### "找不到PostgreSQL"

**解决：** PostgreSQL未安装
```powershell
winget install PostgreSQL.PostgreSQL.16
```

---

## 需要帮助？

如果仍然遇到问题，请在终端中运行以下命令并提供输出：

```cmd
cd /d d:\graduate-work\software
echo === Checking PostgreSQL ===
dir "C:\Program Files\PostgreSQL" /b
echo.
echo === Checking psql ===
where psql
echo.
echo === Checking services ===
sc query | findstr postgres
echo.
echo === Checking port ===
netstat -ano | findstr :5432
```

将输出发给我，我会帮你诊断问题！


