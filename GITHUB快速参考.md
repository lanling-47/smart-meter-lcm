# 🚀 GitHub上传 - 快速参考

## 📋 三种上传方式

### 🎯 方式1：一键上传（最简单）

```
双击：UPLOAD_TO_GITHUB.bat
```

按照提示操作：
1. 输入GitHub仓库URL
2. 输入用户名和Token
3. 完成！

---

### 🎯 方式2：命令行上传

```bash
# 1. 打开CMD
cd d:\graduate-work\software

# 2. 初始化Git
git init

# 3. 添加文件
git add .

# 4. 提交
git commit -m "Initial commit: Smart Meter LCM System v1.0.0"

# 5. 添加远程仓库（替换为你的URL）
git remote add origin https://github.com/YOUR_USERNAME/smart-meter-lcm.git

# 6. 推送
git branch -M main
git push -u origin main
```

---

### 🎯 方式3：GitHub Desktop（图形界面）

1. 下载：https://desktop.github.com/
2. 登录GitHub账号
3. File → Add local repository → 选择项目文件夹
4. Commit to main
5. Publish repository

---

## 🔑 创建Personal Access Token

**为什么需要？**
- GitHub不再支持密码推送
- 需要使用Token作为密码

**如何创建？**

1. 访问：https://github.com/settings/tokens
2. Generate new token (classic)
3. 勾选 `repo` 权限
4. Generate token
5. **复制Token**（只显示一次！）
6. 推送时用Token替代密码

---

## 📝 上传前检查清单

- ✅ `.gitignore` 已创建（已完成）
- ✅ `README.md` 已完善（已完成）
- ✅ `LICENSE` 已添加（已完成）
- ✅ 敏感信息已移除
- ✅ 大文件已排除
- ✅ 代码已测试

---

## 🎯 在GitHub创建仓库

1. 访问：https://github.com/new
2. 填写：
   - Repository name: `smart-meter-lcm`
   - Description: `智能电表全生命周期管理系统`
   - Public/Private: 选择
   - ❌ **不要勾选** "Initialize with README"
3. Create repository
4. 复制仓库URL

---

## 🔄 后续更新代码

```bash
cd d:\graduate-work\software

# 查看修改
git status

# 添加修改
git add .

# 提交
git commit -m "描述你的更改"

# 推送
git push
```

---

## 🚨 常见错误

### 错误1：git不是内部或外部命令

**解决：** 安装Git
```
https://git-scm.com/download/win
```

### 错误2：推送被拒绝（rejected）

**解决：** 先拉取
```bash
git pull origin main --allow-unrelated-histories
git push
```

### 错误3：需要密码

**解决：** 使用Token
```
创建Token：https://github.com/settings/tokens
用Token替代密码
```

---

## 📞 需要帮助？

查看完整指南：`GITHUB上传指南.md`

---

## ⚡ 最快方式

```bash
# 一行命令完成（替换URL）
cd d:\graduate-work\software && git init && git add . && git commit -m "Initial commit" && git remote add origin YOUR_GITHUB_URL && git branch -M main && git push -u origin main
```

---

## 🎉 上传成功后

1. ✅ 访问你的仓库
2. ✅ 添加项目描述和标签
3. ✅ 邀请协作者（如果需要）
4. ✅ 启用Issues和Discussions
5. ✅ 添加项目截图到README

---

**现在就开始上传吧！** 🚀

