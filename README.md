# Git 日志与版本回退实训（头歌 EduCoder）

本仓库记录了头歌《Git 分布式管理——日志和版本回退》实训的 4 关题目、答案命令、脚本与实验报告。

## 快速一览

| 关卡 | 题目 | 脚本 | 核心命令 |
|------|------|------|----------|
| 第 1 关 | 回到第一次提交（撤销最近一次提交） | `step1/4-1.sh` | `git revert HEAD` |
| 第 2 关 | 回到指定提交（回到第一次提交的版本） | `step2/4-2.sh` | `git reset --hard HEAD~2` |
| 第 3 关 | 撤销修改 | `step3/4-3.sh` | `git checkout -- helloGit` |
| 第 4 关 | 删除文件 | `step4/4-4.sh` | `git rm --cached helloGit` |

> **勘误**：实训截图第 2 关填写的 `git reset --hard HEAD-2` 是错误的，`HEAD-2` 不是合法引用；正确写法为 `git reset --hard HEAD~2`。本仓库脚本均采用正确写法。

平台第 1 关评测记录：评测通过，代码修改行数 1，耗时 0.13 S，内存 14.64 MB，评测时间 2026-12-14 18:31。

## 仓库结构

```text
.
├── README.md                          # 本说明
├── .gitignore
├── step1/4-1.sh                       # 第 1 关答案脚本
├── step2/4-2.sh                       # 第 2 关答案脚本
├── step3/4-3.sh                       # 第 3 关答案脚本
├── step4/4-4.sh                       # 第 4 关答案脚本
├── docs/
│   ├── 头歌Git实训_原题与答案.md        # 4 关原题、知识点、答案与勘误
│   ├── Git实训_实验报告.md             # 实验报告（Markdown 版）
│   └── Git实训_实验报告.docx           # 实验报告（Word 版）
├── demo/
│   └── setup_training.ps1             # 复现头歌初始练习仓库 gitTraining
└── scripts/
    └── push_to_github.ps1             # 创建 GitHub 仓库并推送
```

## 在本地复现实训环境

运行演示脚本，会在临时目录建好与头歌平台一致的 `gitTraining` 仓库（`master` 分支 3 次提交：`helloGit1`、`helloGit2`、`helloGit3`）：

```powershell
.\demo\setup_training.ps1
```

> 每关相互独立：练习下一关前请重新运行 `.\demo\setup_training.ps1` 恢复三次提交的初始状态。

随后进入 `$env:TEMP\gitTraining`，即可真实执行 4 关命令并观察效果：

```bash
cd "$env:TEMP\gitTraining"
git log --pretty=oneline

# 第 1 关：撤销最近一次提交（新增反向提交，保留历史）
git revert HEAD

# 第 2 关：回退到第一次提交（丢弃第 2、3 次提交）
git reset --hard HEAD~2

# 第 3 关：丢弃未暂存的修改
echo "wrong content" > helloGit
git checkout -- helloGit

# 第 4 关：从版本库删除但保留本地文件
git rm --cached helloGit
git commit -m "remove helloGit from repository"
```

## 提交到自己的 GitHub 仓库

### 方式一：一键脚本（自动创建远程仓库并推送）

```powershell
.\scripts\push_to_github.ps1 -Username "你的GitHub用户名" -RepoName "gitTraining" -Token "你的PersonalAccessToken"
```

Token 需具备 `repo` 权限，在 GitHub → Settings → Developer settings → Personal access tokens 中生成；脚本不会把 Token 写入 `.git/config`。若本机已通过 Git Credential Manager 登录 GitHub，可省略 `-Token`。

### 方式二：手动命令

```powershell
git init
git add .
git commit -m "feat: 完成 Git 日志与版本回退实训及实验报告"
git branch -M main
git remote add origin https://github.com/<用户名>/<仓库名>.git
git push -u origin main
```

## 核心知识点

- `git log -p -2` / `--stat` / `--pretty=oneline`：查看提交历史与差异。
- `git revert HEAD`：新增反向提交抵消最近一次提交，**不改写历史**，适合已推送的公共分支。
- `git reset --hard HEAD~2`：移动 `HEAD` 并清空暂存区/工作区，回退到指定提交，**改写历史**，慎用。
- `git reset HEAD <文件>`：取消暂存；`git checkout -- <文件>`：丢弃工作区未暂存修改。
- `git rm --cached <文件>`：从版本库删除但保留工作区文件。
- `git reflog`：找回被 `reset --hard` 丢弃的提交。

详细原理、逐关步骤与实验心得见 [`docs/Git实训_实验报告.md`](docs/Git实训_实验报告.md) 与 [`docs/头歌Git实训_原题与答案.md`](docs/头歌Git实训_原题与答案.md)。
