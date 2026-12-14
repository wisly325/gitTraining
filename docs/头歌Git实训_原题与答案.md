# 头歌 Git 实训：日志和版本回退（原题与答案）

> 本文件还原自实训详情页截图（评测时间：2026-12-14 18:31）及头歌《Git 分布式管理——日志和版本回退》实训原题，共 4 关。
> 平台预设本地仓库 `gitTraining`，`master` 分支上有三次提交：第 1 次添加 `helloGit1`，第 2 次添加 `helloGit2`，第 3 次添加 `helloGit3`。

## 截图还原记录

| 关卡 | 截图标题 | 脚本文件 | 截图中的答案 | 评测结果 |
|------|----------|----------|--------------|----------|
| 第 1 关 | 回到第一次提交（撤销最近一次提交） | `step1/4-1.sh` | `git revert HEAD` | 评测通过，代码修改行数 1，耗时 0.13 S，内存 14.64 MB，2026-12-14 18:31 |
| 第 2 关 | 回到指定提交（回到第一次提交的版本） | `step2/4-2.sh` | `git reset --hard HEAD-2` | 需修正：`HEAD-2` 不是合法引用，正确写法为 `HEAD~2` |

> **重要勘误**：截图中第 2 关填写的 `git reset --hard HEAD-2` 在 Git 中会报错 `fatal: ambiguous argument 'HEAD-2'`，不能通过评测；正确命令是 `git reset --hard HEAD~2`（或 `HEAD^^`）。本仓库 `step2/4-2.sh` 给出可运行的标准答案。

---

## 第 1 关：回到前一次提交（`git revert`）

### 任务描述

如果提交到本地仓库中的代码发现了 bug，就必须将代码回到上一个版本。在 Git 中，一次提交就对应着一个版本，因此可以根据日志信息进行版本回退。

本关任务：将本地仓库回退到上一个版本（撤销最近一次提交）。

### 相关知识

**1. 强大的 `git log`**

```bash
git log -p            # 查看提交内容差异
git log -p -2         # 只显示最近两次更新的差异
git log --word-diff   # 单词级对比，适合书籍、论文等大文本文件
git log --stat        # 仅显示增加/减少的行数统计
git log --pretty=oneline  # 每个提交单行显示
```

`--pretty` 还支持 `short`、`full`、`fuller` 等展示信息多少不同的选项。

**2. 用 `git revert` 实现版本回退**

`git revert` 撤销提交时会保留所撤销提交的历史记录，并把撤销操作作为一次**新的提交**：提交一个新版本，把要撤销的版本内容反向修改回去。因此版本会递增，历史不会被删除。

```bash
git revert HEAD
```

**3. `git reset` 与 `git revert` 的区别**

| 对比项 | `git revert` | `git reset` |
|--------|--------------|-------------|
| 实现方式 | 用一次新的 commit 抵消之前的 commit | 直接把 HEAD 指针移到指定 commit，删除其后的提交记录 |
| 历史记录 | 保留，HEAD 继续前进 | 被重置的提交从当前分支消失 |
| 合并老分支 | 抵消的改动不会再次出现 | 被删除的提交在再次 merge 时可能重新引入 |
| 适用场景 | 已推送到远程、多人协作的仓库 | 本地尚未推送的错误提交 |

`git reset` 常用形式与模式：

```bash
git reset HEAD            # 取消暂存（默认 --mixed，不移动 HEAD）
git reset HEAD <文件名>    # 将某个文件从暂存区移出
git reset HEAD^           # 回退到前一次提交
git reset <commit-id>     # 回退到指定提交
```

- `--soft`：暂存区和工作目录都不改变，只移动 HEAD。
- `--mixed`（默认）：暂存区与指定提交同步，工作目录不变。
- `--hard`：暂存区、工作目录都同步到指定提交（会丢弃未提交改动，慎用）。

### 编程要求

平台已准备本地仓库 `gitTraining`，在 `master` 分支进行了三次提交（依次添加 `helloGit1`、`helloGit2`、`helloGit3`）。现发现 `helloGit3` 内容有错误，需要撤销第三次提交。补全 `Begin` 至 `End` 之间的脚本。

### 标准答案（`step1/4-1.sh`）

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以撤销最近一次提交
#********** Begin **********#
git revert HEAD
#********** End **********#
```

备选方案（若严格按"让 HEAD 指向第二次提交"的要求，应使用 reset 而非 revert）：

```bash
git reset --hard HEAD~1
```

---

## 第 2 关：回到指定提交

### 任务描述

`helloGit3`、`helloGit2` 内容均有错误，需要撤销第三次、第二次提交，让 `HEAD` 指向第一次提交，并选择 `--hard` 模式。

### 相关知识

`git reset --hard HEAD~2` 把当前分支回退到当前提交的前两个版本（祖父级提交），同时清空暂存区与工作目录中的改动。

- `git reset`：重置当前分支的 HEAD 指针及工作目录、暂存区状态。
- `--hard`：不仅移动 HEAD，还清除工作目录和暂存区的全部更改。
- `HEAD~2`：当前提交往前数 2 个提交（等价于 `HEAD^^`）。

补充：如果不希望删除历史，可以用 `git revert HEAD~2..HEAD` 通过新增反向提交来抵消最近两次提交，但此时 HEAD 不会指向第一次提交。

> **风险提示**：`git reset --hard` 会丢弃指定提交之后的所有工作成果，包括未提交的修改和新增文件，执行前务必确认。

### 标准答案（`step2/4-2.sh`）

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以回到第一次提交的版本
#********** Begin **********#
git reset --hard HEAD~2
#********** End **********#
```

> 截图中填写的 `HEAD-2` 是错误的连字符写法，正确为 `HEAD~2`。

---

## 第 3 关：撤销修改

### 任务描述

平台已准备本地仓库 `gitTraining`，在 `master` 分支进行了一次提交，把文件 `helloGit` 提交到了本地仓库；随后又对 `helloGit` 进行了修改，但**尚未 `add` 到暂存区**。现在发现此修改有错误，需要丢弃。

本关任务：丢弃 `helloGit` 中尚未添加到暂存区的修改。

### 相关知识

1. 已经 `add` 进暂存区的错误修改：

```bash
git reset HEAD <文件名>   # 撤销暂存，修改仍保留在工作区
```

若还需连同工作区一起彻底丢弃，可用 `git reset --hard HEAD`。

2. 尚未 `add` 进暂存区的错误修改：

```bash
git checkout -- helloGit  # 用最近一次提交的版本覆盖工作区文件
```

注意：`git checkout -- <文件>` 无法撤销已暂存的修改，必须先用 `git reset HEAD <文件>` 移出暂存区。

### 标准答案（`step3/4-3.sh`）

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以丢弃helloGit的修改
#********** Begin **********#
git checkout -- helloGit
#********** End **********#
```

备选：`git reset --hard HEAD`（会丢弃整个工作区与暂存区的未提交改动，范围更大）。

---

## 第 4 关：删除文件

### 任务描述

平台已准备本地仓库 `gitTraining`，在 `master` 分支进行了一次提交，将文件 `helloGit` 提交到了本地仓库。现在需要将 `helloGit` 从版本库删除，但仍保留在工作区。

本关任务：将 `helloGit` 从本地版本库中删除，但仍保留在工作区。

### 相关知识

```bash
git rm <文件路径>            # 从暂存区/分支删除，同时工作区也删除
git rm --cached <文件路径>   # 从暂存区/分支删除，但保留工作区文件
git rm -f <文件路径>         # 强制删除已暂存的修改
```

无论哪种方式都相当于在本地做了修改，`git rm --cached` 之后还需 `git commit -m "提交信息"` 才能让删除进入提交历史。若文件已 `add` 到暂存区而未提交，直接 `git rm` 会报错，需要用 `--cached` 或 `-f`。

### 标准答案（`step4/4-4.sh`）

```bash
#进入gitTraining
cd gitTraining

#请在下方Begin至End星号线内填写git命令以将helloGit从版本库删除但保留在工作区
#********** Begin **********#
git rm --cached helloGit
#********** End **********#
```

> 若要在真实仓库中让删除生效并写入提交历史，请继续执行 `git commit -m "remove helloGit from repository"`。

---

## 命令速查表

| 场景 | 命令 | 是否改写历史 |
|------|------|--------------|
| 查看提交差异 | `git log -p -2` / `git log --stat` | 否 |
| 撤销最近一次提交（保留历史） | `git revert HEAD` | 否（新增提交） |
| 回退到前两次提交（丢弃历史） | `git reset --hard HEAD~2` | 是 |
| 取消暂存 | `git reset HEAD <文件>` | 否 |
| 丢弃工作区未暂存修改 | `git checkout -- <文件>` | 否 |
| 从版本库删除但保留本地文件 | `git rm --cached <文件>` | 需再 commit |
