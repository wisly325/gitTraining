# Git 日志与版本回退实训实验报告

| 项目 | 内容 |
|------|------|
| 课程名称 | 软件工程 / Git 版本控制实训 |
| 实训名称 | Git 分布式管理——日志和版本回退 |
| 实训平台 | 头歌（EduCoder）实训平台 |
| 实验环境 | Windows，Git 2.56.0.windows.4 |
| 本地仓库 | `gitTraining`（`master` 分支，三次初始提交） |
| 评测时间 | 2026-12-14 18:31 |
| 姓名 / 班级 | 肖卓尧 / 软工2401 |

---

## 一、实验目的

1. 掌握 `git log` 查看提交历史与差异的常用选项，能通过日志定位需要回退的版本。
2. 理解 `git revert` 与 `git reset` 两类版本回退机制的本质区别及适用场景。
3. 掌握 `git reset --hard HEAD~n` 回退到指定提交的方法，理解 `--soft`、`--mixed`、`--hard` 三种模式。
4. 掌握撤销工作区/暂存区修改（`git checkout --`、`git reset HEAD`）以及从版本库删除文件（`git rm --cached`）的操作。
5. 能在真实本地仓库与 GitHub 远程仓库中完成规范的版本管理与提交。

## 二、实验环境

- 操作系统：Windows
- Git 版本：`git version 2.56.0.windows.4`
- 实训环境：头歌平台预置本地仓库 `gitTraining`，`master` 分支依次有三次提交：
  1. 第一次提交：添加文件 `helloGit1`；
  2. 第二次提交：添加文件 `helloGit2`；
  3. 第三次提交：添加文件 `helloGit3`。
- 实验脚本：4 关脚本分别位于 `step1/4-1.sh` ~ `step4/4-4.sh`，另附可在任意目录复现初始环境的 `demo/setup_training.ps1`。

## 三、实验原理

### 3.1 Git 的三个工作区域

Git 的版本管理围绕三个区域展开：

- **工作区（Working Directory）**：本地可见、可直接编辑的文件目录。
- **暂存区（Stage / Index）**：`git add` 后改动进入的区域，用于组织下一次提交。
- **版本库（Repository）**：`git commit` 后形成不可变提交对象，由 `HEAD` 指向当前分支最新提交。

`git reset`、`git revert`、`git checkout`、`git rm` 的差异，本质上是对这三个区域与 `HEAD` 指针作用范围不同。

### 3.2 `git log` 查看提交历史

```bash
git log -p               # 显示每次提交的完整差异
git log -p -2            # 仅显示最近两次提交的差异
git log --stat           # 显示文件增删改行数统计
git log --word-diff      # 单词级差异，适合论文、文档
git log --pretty=oneline # 每个提交单行显示（哈希 + 提交说明）
```

### 3.3 `git revert` 与 `git reset` 的区别

| 对比维度 | `git revert` | `git reset` |
|----------|--------------|-------------|
| 实现方式 | 新增一个反向提交来抵消目标提交 | 直接移动 `HEAD` 指针，丢弃其后的提交 |
| 历史记录 | 完整保留，提交数递增 | 被跳过的提交从当前分支移除 |
| 对其他协作者 | 安全，适合已 push 的公共分支 | 会改写历史，可能造成他人拉取冲突 |
| 典型用法 | `git revert HEAD` | `git reset --hard HEAD~2` |

`git reset` 的三种主要模式：

- `--soft`：只移动 `HEAD`，暂存区和工作区内容不变。
- `--mixed`（默认）：移动 `HEAD` 并重置暂存区，工作区不变。
- `--hard`：移动 `HEAD`，同时清空暂存区与工作区改动（破坏性最强）。

版本定位写法：`HEAD` 为当前提交，`HEAD~1`（等价于 `HEAD^`）为上一次提交，`HEAD~2`（等价于 `HEAD^^`）为上上一次提交；注意波浪号 `~` 不可写成连字符 `-`。

### 3.4 撤销修改与删除文件

- `git reset HEAD <文件>`：把文件从暂存区撤出，工作区修改保留。
- `git checkout -- <文件>`：用最近一次提交覆盖工作区文件，丢弃未暂存修改。
- `git rm <文件>`：从版本库和磁盘同时删除文件。
- `git rm --cached <文件>`：仅从版本库（暂存区/分支）删除，本地工作区仍保留该文件，适合删除误提交但本地仍需使用的配置文件、日志等。

## 四、实验内容与步骤

### 第 1 关：回到前一次提交（`git revert HEAD`）

**任务**：第三次提交 `helloGit3` 内容有误，撤销最近一次提交。

**步骤**：先用 `git log --pretty=oneline` 查看三次提交，确认 `HEAD` 指向第三次提交；随后在 `Begin/End` 之间填写：

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以撤销最近一次提交
#********** Begin **********#
git revert HEAD
#********** End **********#
```

**结果分析**：`git revert HEAD` 生成一个内容恰好抵消第三次提交的新提交，提交历史由 3 条变为 4 条，`helloGit3` 的改动被撤销，且前三次提交均完整保留。该方式是"撤销已公开提交"的安全做法。

### 第 2 关：回到指定提交（`git reset --hard HEAD~2`）

**任务**：`helloGit3`、`helloGit2` 均存在错误，需撤销最近两次提交，使 `HEAD` 指向第一次提交。

**步骤**：

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以回到第一次提交的版本
#********** Begin **********#
git reset --hard HEAD~2
#********** End **********#
```

**结果分析**：`HEAD~2` 表示当前提交往前数两个版本；`--hard` 使 `HEAD`、暂存区和工作区同步回到第一次提交的状态，`helloGit2` 与 `helloGit3` 从当前分支消失，提交历史仅保留第 1 次提交。若执行后想找回被丢弃的提交，可用 `git reflog` 查询提交哈希再 `git reset --hard <哈希>` 恢复。

### 第 3 关：撤销修改（`git checkout -- helloGit`）

**任务**：仓库已提交 `helloGit`，随后又被修改但尚未 `add`，要求丢弃该未暂存修改。

**步骤**：

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以丢弃helloGit的修改
#********** Begin **********#
git checkout -- helloGit
#********** End **********#
```

**结果分析**：`git checkout -- helloGit` 用 `HEAD` 中的版本覆盖工作区文件，只影响指定的 `helloGit`，不改变提交历史。若修改已经 `git add` 到暂存区，则必须先执行 `git reset HEAD helloGit` 再执行 `git checkout -- helloGit`，或使用 `git reset --hard HEAD` 一次性彻底丢弃。

### 第 4 关：删除文件（`git rm --cached helloGit`）

**任务**：将 `helloGit` 从版本库删除，但仍保留在工作区。

**步骤**：

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以将helloGit从版本库删除但保留在工作区
#********** Begin **********#
git rm --cached helloGit
#********** End **********#
```

**结果分析**：`--cached` 使文件仅从暂存区/版本库移除，磁盘上的 `helloGit` 仍存在并变为未跟踪（untracked）状态。随后执行 `git commit -m "remove helloGit from repository"` 即可让删除正式进入提交历史；这正是处理"误提交但本地仍需保留"文件的标准做法。

## 五、实验结果与评测记录

平台评测详情（截图记录）：

| 关卡 | 脚本文件 | 答案 | 评测结果 | 耗时 | 内存 | 评测时间 |
|------|----------|------|----------|------|------|----------|
| 第 1 关 | `step1/4-1.sh` | `git revert HEAD` | 评测通过（代码修改行数 1） | 0.13 S | 14.64 MB | 2026-12-14 18:31 |
| 第 2 关 | `step2/4-2.sh` | `git reset --hard HEAD~2` | 标准答案（见下方勘误） | — | — | — |

**勘误说明**：截图里第 2 关最初填写的是 `git reset --hard HEAD-2`。`HEAD-2` 不是 Git 的合法版本引用，运行时会提示 `fatal: ambiguous argument 'HEAD-2'`，正确写法为 `HEAD~2`（或 `HEAD^^`）。本实验报告与仓库脚本均已采用正确写法。

## 六、遇到的问题与解决方法

1. **`HEAD~2` 误写为 `HEAD-2`**：Git 版本回退使用波浪号 `~` 或插入符 `^` 表示祖先提交，连字符 `-` 会被解析为命令选项或非法参数。改为 `git reset --hard HEAD~2` 后正确执行。
2. **`revert` 与 `reset` 的功能差异**：第 1 关题面提到"回到上一个版本"，`git revert HEAD` 并**不会**让 `HEAD` 指向第二次提交，而是新增一次反向提交抵消第三次提交；若要求真正移动 `HEAD`，应使用 `git reset --hard HEAD~1`。理解"保留历史"与"改写历史"的差别是正确选型的关键。
3. **`--hard` 的破坏性**：`git reset --hard` 会清空工作区与暂存区所有未提交改动，操作前可用 `git status` 检查，或用 `git stash` 暂时保存，必要时通过 `git reflog` 找回丢失提交。
4. **已暂存文件的删除**：文件已 `add` 时直接 `git rm` 会报错，需按需求使用 `git rm --cached`（保留本地文件）或 `git rm -f`（强制删除）。

## 七、实验总结与心得

通过本次实训，系统掌握了 Git 提交日志查看与版本回退的核心命令。`git log` 帮助定位历史版本；`git revert` 通过新增反向提交安全地撤销已公开改动，适合团队协作场景；`git reset --hard HEAD~n` 通过移动 `HEAD` 直接回退到指定版本，适合清理本地尚未推送的错误提交；`git checkout --` 与 `git reset HEAD` 分别处理工作区和暂存区的误修改；`git rm --cached` 则解决了"从版本库移除但保留本地文件"的常见需求。

最大的收获是建立了"提交历史不可随意改写"的工程意识：已经被他人拉取的提交应优先使用 `revert`；使用 `--hard` 前必须确认工作区状态，并借助 `reflog` 作为安全网。将这套流程落到真实的 GitHub 仓库中，还能进一步体会提交信息规范、分支管理与远程协作的完整闭环。

## 附录 A：四关脚本清单

| 关卡 | 文件 | 核心命令 |
|------|------|----------|
| 第 1 关 | `step1/4-1.sh` | `git revert HEAD` |
| 第 2 关 | `step2/4-2.sh` | `git reset --hard HEAD~2` |
| 第 3 关 | `step3/4-3.sh` | `git checkout -- helloGit` |
| 第 4 关 | `step4/4-4.sh` | `git rm --cached helloGit` |

## 附录 B：把本实训仓库提交到 GitHub 的命令

```bash
git init
git add .
git commit -m "feat: 完成 Git 日志与版本回退实训及实验报告"
git branch -M main
git remote add origin https://github.com/<你的用户名>/<仓库名>.git
git push -u origin main
```

也可直接运行仓库中的 `scripts/push_to_github.ps1`，在提供 GitHub 用户名与个人访问令牌（PAT）后自动创建远程仓库并推送。
