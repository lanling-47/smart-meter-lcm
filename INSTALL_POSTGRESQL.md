# 🔧 PostgreSQL安装指南

## 问题诊断结果

❌ PostgreSQL未安装或未运行
❌ 端口5432无法连接
❌ 没有找到PostgreSQL服务

---

## 解决方案1: 使用winget安装PostgreSQL（最简单）

### 步骤1: 安装PostgreSQL

在PowerShell中运行（**以管理员身份**）：

```powershell
winget install PostgreSQL.PostgreSQL
```

### 步骤2: 设置密码

安装过程中会要求设置postgres用户的密码，**请记住这个密码**！

建议使用: `postgres`

### 步骤3: 添加到PATH

```powershell
# 以管理员身份运行
$pgPath = "C:\Program Files\PostgreSQL\16\bin"
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";$pgPath", "Machine")
```

### 步骤4: 重启终端并验证

```powershell
# 关闭所有PowerShell窗口，重新打开
psql --version
```

---

## 解决方案2: 手动下载安装

### 步骤1: 下载安装包

访问: https://www.postgresql.org/download/windows/

点击 "Download the installer"

选择最新版本（推荐PostgreSQL 16）

### 步骤2: 运行安装程序

1. 双击下载的安装包
2. 选择安装路径（默认即可）
3. 选择组件（全部勾选）
4. 设置数据目录（默认即可）
5. **设置postgres用户密码**（建议: postgres）
6. 设置端口（默认5432）
7. 选择区域设置（默认即可）
8. 完成安装

### 步骤3: 验证安装

```powershell
# 检查服务
Get-Service | Where-Object {$_.Name -like "*postgres*"}

# 检查端口
Test-NetConnection -ComputerName localhost -Port 5432

# 检查psql
psql --version
```

---

## 解决方案3: 使用Docker（适合开发）

如果你有Docker Desktop：

### 步骤1: 创建docker-compose.yml

```yaml
version: '3.8'
services:
  postgres:
    image: timescale/timescaledb:latest-pg16
    container_name: smart_meter_postgres
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: postgres
      POSTGRES_DB: smart_meter_lcm
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

### 步骤2: 启动

```powershell
cd d:\graduate-work\software
docker-compose up -d
```

---

## 快速安装命令（推荐）

### 使用winget一键安装

```powershell
# 1. 安装PostgreSQL
winget install PostgreSQL.PostgreSQL

# 2. 等待安装完成，设置密码为: postgres

# 3. 添加到PATH（以管理员身份）
$pgPath = "C:\Program Files\PostgreSQL\16\bin"
[Environment]::SetEnvironmentVariable("Path", $env:Path + ";$pgPath", "Machine")

# 4. 重启PowerShell

# 5. 验证
psql --version
Get-Service | Where-Object {$_.Name -like "*postgres*"}
```

---

## 安装后的配置

### 1. 启动PostgreSQL服务

```powershell
# 查找服务名
Get-Service | Where-Object {$_.Name -like "*postgres*"}

# 启动服务（替换为实际服务名）
Start-Service postgresql-x64-16
```

### 2. 测试连接

```powershell
psql -U postgres -c "SELECT version();"
```

### 3. 初始化数据库

```powershell
cd d:\graduate-work\software
.\scripts\init-db.bat
```

---

## 验证清单

安装完成后，运行以下命令验证：

```powershell
# 1. 检查psql命令
psql --version
# 应该显示: psql (PostgreSQL) 16.x

# 2. 检查服务状态
Get-Service | Where-Object {$_.Name -like "*postgres*"}
# 应该显示: Status = Running

# 3. 检查端口
Test-NetConnection -ComputerName localhost -Port 5432
# 应该显示: TcpTestSucceeded = True

# 4. 测试连接
psql -U postgres -c "SELECT 1"
# 应该显示: 1
```

---

## 常见问题

### Q: winget命令不存在？

**A:** 更新Windows或手动安装App Installer：
```
https://apps.microsoft.com/store/detail/app-installer/9NBLGGH4NNS1
```

### Q: 安装后psql仍然找不到？

**A:** 手动添加到PATH：
1. 找到PostgreSQL安装目录（通常是 `C:\Program Files\PostgreSQL\16\bin`）
2. 右键"此电脑" -> "属性" -> "高级系统设置"
3. "环境变量" -> "系统变量" -> "Path" -> "编辑"
4. "新建" -> 输入PostgreSQL的bin目录路径
5. 确定并重启终端

### Q: 服务无法启动？

**A:** 检查日志：
```powershell
Get-EventLog -LogName Application -Source PostgreSQL -Newest 10
```

### Q: 忘记密码？

**A:** 重置密码：
1. 找到 `pg_hba.conf` 文件
2. 将 `md5` 改为 `trust`
3. 重启PostgreSQL服务
4. 使用 `psql -U postgres` 连接
5. 运行 `ALTER USER postgres PASSWORD 'newpassword';`
6. 改回 `md5` 并重启服务

---

## 下一步

安装完成后：

1. **验证安装**
   ```powershell
   psql --version
   ```

2. **初始化数据库**
   ```powershell
   cd d:\graduate-work\software
   .\scripts\init-db.bat
   ```

3. **启动系统**
   ```
   双击: START.bat
   选择: 5 - Start All Services
   ```

---

## 需要帮助？

如果安装过程中遇到问题，请提供：
1. Windows版本
2. 安装方式（winget/手动/Docker）
3. 错误信息截图

我会帮你解决！


