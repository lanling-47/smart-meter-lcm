# 🚀 PostgreSQL 快速安装指南

## ✅ 正确的安装命令

根据winget搜索结果，使用以下命令之一：

### 推荐：安装PostgreSQL 16

```powershell
winget install PostgreSQL.PostgreSQL.16
```

### 或者安装PostgreSQL 17（最新版）

```powershell
winget install PostgreSQL.PostgreSQL.17
```

---

## 📋 完整安装步骤

### 步骤1: 以管理员身份打开PowerShell

1. 按 `Win + X`
2. 选择 **"Windows PowerShell (管理员)"** 或 **"终端 (管理员)"**

### 步骤2: 运行安装命令

```powershell
winget install PostgreSQL.PostgreSQL.16
```

### 步骤3: 安装过程中的设置

安装程序会弹出图形界面，按照以下设置：

1. **Installation Directory**: 保持默认 `C:\Program Files\PostgreSQL\16`
2. **Select Components**: 全部勾选
   - ✅ PostgreSQL Server
   - ✅ pgAdmin 4
   - ✅ Stack Builder
   - ✅ Command Line Tools
3. **Data Directory**: 保持默认
4. **Password**: 输入 `postgres` （**重要：请记住这个密码！**）
5. **Port**: 保持默认 `5432`
6. **Locale**: 保持默认
7. 点击 **Next** 完成安装

### 步骤4: 添加到PATH

安装完成后，在PowerShell中运行（**以管理员身份**）：

```powershell
$pgPath = "C:\Program Files\PostgreSQL\16\bin"
$currentPath = [Environment]::GetEnvironmentVariable("Path", "Machine")
if ($currentPath -notlike "*$pgPath*") {
    [Environment]::SetEnvironmentVariable("Path", "$currentPath;$pgPath", "Machine")
    Write-Host "PostgreSQL added to PATH" -ForegroundColor Green
} else {
    Write-Host "PostgreSQL already in PATH" -ForegroundColor Yellow
}
```

### 步骤5: 重启终端

**关闭所有PowerShell窗口，重新打开**

### 步骤6: 验证安装

```powershell
# 检查psql命令
psql --version

# 检查PostgreSQL服务
Get-Service | Where-Object {$_.Name -like "*postgres*"}

# 测试连接（密码：postgres）
psql -U postgres -c "SELECT version();"
```

---

## 🎯 快速验证命令

复制并运行以下命令验证安装：

```powershell
# 1. 检查psql
Write-Host "Checking psql..." -ForegroundColor Yellow
psql --version

# 2. 检查服务
Write-Host "`nChecking PostgreSQL service..." -ForegroundColor Yellow
Get-Service | Where-Object {$_.Name -like "*postgres*"} | Format-Table Name, Status, DisplayName

# 3. 检查端口
Write-Host "`nChecking port 5432..." -ForegroundColor Yellow
Test-NetConnection -ComputerName localhost -Port 5432 -InformationLevel Detailed

# 4. 测试连接
Write-Host "`nTesting database connection..." -ForegroundColor Yellow
psql -U postgres -c "SELECT 1 as test;"
```

---

## ✅ 安装成功标志

如果看到以下输出，说明安装成功：

### psql --version
```
psql (PostgreSQL) 16.12
```

### Get-Service
```
Status  Name              DisplayName
------  ----              -----------
Running postgresql-x64-16 PostgreSQL Database Server 16
```

### Test-NetConnection
```
TcpTestSucceeded : True
```

### psql -U postgres -c "SELECT 1"
```
 test
------
    1
(1 row)
```

---

## 🔧 初始化数据库

安装成功后，运行：

```powershell
cd d:\graduate-work\software
.\scripts\init-db.bat
```

应该看到：

```
==========================================
Smart Meter LCM - Database Initialization
==========================================

Checking PostgreSQL client...
[OK] PostgreSQL client is installed

Checking PostgreSQL connection...
[OK] PostgreSQL connection successful

Creating database smart_meter_lcm...
[OK] Database created

...

Database initialization completed!
```

---

## 🚀 启动系统

数据库初始化完成后：

```
双击: START.bat
选择: 5 - Start All Services
```

然后访问：http://localhost:5173

---

## ❌ 常见问题

### Q: winget命令不存在？

**A:** 安装App Installer：
```
https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1
```

或者手动下载PostgreSQL：
```
https://www.postgresql.org/download/windows/
```

### Q: 安装后psql仍然找不到？

**A:** 手动添加到PATH：

1. 按 `Win + R`，输入 `sysdm.cpl`，回车
2. 点击 "高级" 标签
3. 点击 "环境变量"
4. 在 "系统变量" 中找到 "Path"，点击 "编辑"
5. 点击 "新建"，输入：`C:\Program Files\PostgreSQL\16\bin`
6. 点击 "确定" 保存
7. **重启所有终端窗口**

### Q: 服务无法启动？

**A:** 手动启动服务：

```powershell
# 查找服务名
Get-Service | Where-Object {$_.Name -like "*postgres*"}

# 启动服务（替换为实际服务名）
Start-Service postgresql-x64-16
```

### Q: 忘记密码？

**A:** 在安装时设置的密码，默认建议是 `postgres`

如果忘记，需要重置：
1. 找到 `C:\Program Files\PostgreSQL\16\data\pg_hba.conf`
2. 将所有 `md5` 改为 `trust`
3. 重启PostgreSQL服务
4. 使用 `psql -U postgres` 连接（无需密码）
5. 运行：`ALTER USER postgres PASSWORD 'postgres';`
6. 改回 `md5` 并重启服务

---

## 📞 需要帮助？

如果遇到问题，请提供：

1. 运行 `psql --version` 的输出
2. 运行 `Get-Service | Where-Object {$_.Name -like "*postgres*"}` 的输出
3. 错误信息截图

---

## 🎉 下一步

安装完成后：

1. ✅ 验证安装
2. ✅ 初始化数据库：`.\scripts\init-db.bat`
3. ✅ 启动系统：双击 `START.bat`
4. ✅ 访问：http://localhost:5173
5. ✅ 登录：admin / admin123

**祝使用愉快！** 🚀


