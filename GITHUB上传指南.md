# 📤 GitHub上传完整指南

## 🎯 目标

将智能电表LCM系统上传到你的GitHub仓库

---

## 📋 准备工作

### 1. 确保已安装Git

打开CMD，检查Git是否安装：

```bash
git --version
```

如果未安装，下载安装：https://git-scm.com/download/win

### 2. 配置Git（首次使用）

```bash
git config --global user.name "你的名字"
git config --global user.email "你的邮箱@example.com"
```

### 3. 在GitHub创建新仓库

1. 访问：https://github.com
2. 登录你的账号
3. 点击右上角 `+` → `New repository`
4. 填写信息：
   - Repository name: `smart-meter-lcm`（或其他名字）
   - Description: `智能电表全生命周期管理系统`
   - Public/Private: 选择公开或私有
   - ❌ **不要勾选** "Initialize this repository with a README"
5. 点击 `Create repository`

---

## 🚀 上传步骤

### 方式1：使用命令行（推荐）

#### 步骤1：打开CMD，进入项目目录

```bash
cd d:\graduate-work\software
```

#### 步骤2：初始化Git仓库

```bash
git init
```

#### 步骤3：添加所有文件

```bash
git add .
```

#### 步骤4：提交到本地仓库

```bash
git commit -m "Initial commit: Smart Meter LCM System v1.0.0"
```

#### 步骤5：添加远程仓库

```bash
# 替换 YOUR_USERNAME 为你的GitHub用户名
# 替换 smart-meter-lcm 为你的仓库名
git remote add origin https://github.com/YOUR_USERNAME/smart-meter-lcm.git
```

#### 步骤6：推送到GitHub

```bash
# 首次推送
git branch -M main
git push -u origin main
```

如果需要输入用户名和密码：
- 用户名：你的GitHub用户名
- 密码：使用 **Personal Access Token**（不是GitHub密码）

---

### 方式2：使用GitHub Desktop（图形界面）

#### 步骤1：下载并安装GitHub Desktop

https://desktop.github.com/

#### 步骤2：登录GitHub账号

打开GitHub Desktop → File → Options → Accounts → Sign in

#### 步骤3：添加本地仓库

1. File → Add local repository
2. 选择路径：`d:\graduate-work\software`
3. 如果提示"This directory does not appear to be a Git repository"
4. 点击 `create a repository`

#### 步骤4：提交更改

1. 在左侧看到所有文件
2. 在左下角输入提交信息：
   - Summary: `Initial commit`
   - Description: `Smart Meter LCM System v1.0.0`
3. 点击 `Commit to main`

#### 步骤5：发布到GitHub

1. 点击顶部 `Publish repository`
2. 填写信息：
   - Name: `smart-meter-lcm`
   - Description: `智能电表全生命周期管理系统`
   - Keep this code private: 根据需要选择
3. 点击 `Publish repository`

---

## 🔑 创建Personal Access Token（如果需要）

如果使用命令行推送时需要密码，需要创建Token：

### 步骤：

1. 访问：https://github.com/settings/tokens
2. 点击 `Generate new token` → `Generate new token (classic)`
3. 填写信息：
   - Note: `Smart Meter LCM Upload`
   - Expiration: 选择过期时间
   - Select scopes: 勾选 `repo`（所有子选项）
4. 点击 `Generate token`
5. **复制Token**（只显示一次，保存好）
6. 在推送时，用Token替代密码

---

## 📝 完整命令行脚本

创建一个批处理文件方便上传：

```batch
@echo off
echo ============================================================
echo   Uploading to GitHub
echo ============================================================
echo.

cd /d d:\graduate-work\software

echo [1/6] Initializing Git repository...
git init

echo [2/6] Adding all files...
git add .

echo [3/6] Committing to local repository...
git commit -m "Initial commit: Smart Meter LCM System v1.0.0"

echo [4/6] Adding remote repository...
set /p GITHUB_URL="Enter your GitHub repository URL: "
git remote add origin %GITHUB_URL%

echo [5/6] Setting main branch...
git branch -M main

echo [6/6] Pushing to GitHub...
git push -u origin main

echo.
echo ============================================================
echo   Upload completed!
echo ============================================================
echo.
pause
```

保存为 `UPLOAD_TO_GITHUB.bat`，双击运行。

---

## ✅ 验证上传成功

### 1. 访问你的GitHub仓库

```
https://github.com/YOUR_USERNAME/smart-meter-lcm
```

### 2. 检查文件结构

应该看到：
```
├── backend/
├── frontend/
├── database/
├── docs/
├── scripts/
├── .gitignore
├── README.md
└── LICENSE
```

### 3. 检查README显示

GitHub会自动显示README.md的内容

---

## 🔄 后续更新代码

### 修改代码后上传：

```bash
cd d:\graduate-work\software

# 查看修改的文件
git status

# 添加修改的文件
git add .

# 提交更改
git commit -m "描述你的更改"

# 推送到GitHub
git push
```

### 常用Git命令：

```bash
# 查看状态
git status

# 查看提交历史
git log

# 查看远程仓库
git remote -v

# 拉取最新代码
git pull

# 创建新分支
git checkout -b feature/new-feature

# 切换分支
git checkout main

# 合并分支
git merge feature/new-feature
```

---

## 🚨 常见问题

### 问题1：git命令不存在

**解决：** 安装Git
```
下载：https://git-scm.com/download/win
安装后重启CMD
```

### 问题2：推送时要求输入密码

**解决：** 使用Personal Access Token
```
1. 创建Token（见上文）
2. 用Token替代密码
```

### 问题3：推送被拒绝（rejected）

**解决：** 先拉取远程代码
```bash
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### 问题4：文件太大无法上传

**解决：** 检查.gitignore
```bash
# 确保排除了大文件
node_modules/
*.exe
*.log
```

### 问题5：中文文件名显示乱码

**解决：** 配置Git
```bash
git config --global core.quotepath false
```

---

## 📊 推荐的.gitignore配置

已经为你创建了 `.gitignore` 文件，包含：

```
✅ node_modules/        # Node.js依赖
✅ *.exe                # 编译文件
✅ .env                 # 环境变量
✅ *.log                # 日志文件
✅ .vscode/             # IDE配置
✅ dist/                # 构建输出
✅ .cursor/             # Cursor配置
```

---

## 🎯 推荐的提交信息格式

```bash
# 新功能
git commit -m "feat: 添加AI批量预测功能"

# 修复bug
git commit -m "fix: 修复电表删除失败的问题"

# 文档更新
git commit -m "docs: 更新README和API文档"

# 代码重构
git commit -m "refactor: 重构电表管理模块"

# 性能优化
git commit -m "perf: 优化数据库查询性能"

# 测试
git commit -m "test: 添加电表CRUD单元测试"
```

---

## 📦 完整上传清单

上传前检查：

- ✅ `.gitignore` 已创建
- ✅ `README.md` 已完善
- ✅ 敏感信息已移除（密码、Token等）
- ✅ 大文件已排除（node_modules、编译文件等）
- ✅ 代码已测试通过
- ✅ 文档已更新

---

## 🎉 上传后的工作

### 1. 添加LICENSE文件

在GitHub仓库页面：
1. 点击 `Add file` → `Create new file`
2. 文件名输入：`LICENSE`
3. 点击右侧 `Choose a license template`
4. 选择 `MIT License`
5. 点击 `Review and submit`
6. 点击 `Commit new file`

### 2. 添加项目描述和标签

在仓库主页：
1. 点击右上角 ⚙️ 图标
2. 填写 Description
3. 添加 Topics（标签）：
   - `smart-meter`
   - `digital-twin`
   - `ai-prediction`
   - `rul-prediction`
   - `react`
   - `golang`
   - `postgresql`

### 3. 启用GitHub Pages（可选）

如果要部署前端：
1. Settings → Pages
2. Source: 选择分支
3. 点击 Save

---

## 📞 需要帮助？

如果遇到问题：

1. 查看Git官方文档：https://git-scm.com/doc
2. 查看GitHub帮助：https://docs.github.com/
3. 搜索错误信息

---

## 🚀 快速开始

**最简单的方式：**

```bash
# 1. 进入项目目录
cd d:\graduate-work\software

# 2. 初始化并提交
git init
git add .
git commit -m "Initial commit: Smart Meter LCM System v1.0.0"

# 3. 添加远程仓库（替换为你的仓库地址）
git remote add origin https://github.com/YOUR_USERNAME/smart-meter-lcm.git

# 4. 推送到GitHub
git branch -M main
git push -u origin main
```

**就这么简单！** 🎊

