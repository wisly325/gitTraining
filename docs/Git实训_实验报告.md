# Git 日志与版本回退实训实验报告

## 1  任务概述

本次实践以 Git 版本控制中的日志查看和版本回退为核心内容，依托头歌实践教学平台的《Git 分布式管理——日志和版本回退》实训完成，属于版本控制工具的专项操作训练。

实训平台在本地预置了仓库 gitTraining，其 master 分支依次有三次提交：第一次添加 helloGit1，第二次添加 helloGit2，第三次添加 helloGit3。围绕这三个版本，实践设置了四个递进的任务：

（1）回到前一次提交：发现 helloGit3 内容有误，撤销最近一次提交；

（2）回到指定提交：helloGit3、helloGit2 均有错误，把 HEAD 指向第一次提交；

（3）撤销修改：helloGit 已提交，随后被修改但尚未加入暂存区，需要丢弃该修改；

（4）删除文件：把 helloGit 从版本库中删除，但保留在工作区。

任务目的包括：① 熟悉 git log 常用选项（-p、-2、--stat、--pretty=oneline 等），能通过提交历史定位目标版本；② 掌握 git revert 与 git reset 的作用范围、历史影响和适用场景；③ 掌握 git checkout --、git reset HEAD 撤销工作区与暂存区修改的方法，以及 git rm --cached 从版本库删除但保留本地文件的用法；④ 在真实本地仓库和 GitHub 远程仓库中完成规范的版本管理，形成可复现的操作记录和实验报告。

## 2  任务分析

### 2.1 工作重点

本次实践的重点是理解 Git 的三个工作区域（工作区、暂存区、版本库）以及 HEAD 指针的含义，并据此判断每条命令的作用对象。同样是撤销修改，git revert 新增反向提交、不改写历史，git reset 移动分支指针、丢弃后续提交，git checkout -- 只覆盖工作区文件，git rm --cached 只操作暂存区，作用层次各不相同。只有明确命令作用于哪一区，才能在四个任务中选对命令与参数。

### 2.2 技术方案

日志定位使用 git log --pretty=oneline 和 git log -p，确认每次提交的哈希与变化内容，确定 HEAD 当前所在位置。版本回退按任务要求区分两种路径：撤销最近一次提交采用 git revert HEAD，生成一个内容相反的新提交；回到第一次提交采用 git reset --hard HEAD~2，把 HEAD、暂存区和工作区一并回退。工作区修改使用 git checkout -- helloGit 恢复，文件删除使用 git rm --cached helloGit 移出版本库、保留本地副本。

### 2.3 工程实施方案

实施采用“一关一测、独立复现”的方式：每关开始前，运行 demo/setup_training.ps1 重新生成三次提交的 gitTraining 初始仓库，再执行该关脚本中的命令，然后用 git log --oneline、git status 和目录文件列表核对结果。四关脚本按平台要求保留 Begin/End 星号线，可直接提交平台评测；全部完成后将脚本、整理资料和报告按阶段提交到 GitHub 仓库。

### 2.4 工具使用方案

头歌平台提供初始仓库和自动评测；Git 2.56.0（Windows）用于本地执行版本控制命令；Windows PowerShell 用于脚本运行和文件操作；GitHub 用于远程仓库托管与提交记录留存；Markdown 与 Word 用于文档整理和报告撰写。

### 2.5 重难点分析

（1）revert 与 reset 的语义差异。第 1 关题面要求撤销最近一次提交，git revert HEAD 会新增一条反向提交，历史记录保留；git reset --hard HEAD~1 才使 HEAD 真正指向上一次提交。两者结果不同，需结合题面要求与评测反馈选择。

（2）版本引用的写法。HEAD~2 表示当前提交的前两个提交，波浪号不能写成连字符。第 2 关最初写成 HEAD-2，Git 报 ambiguous argument 错误，改为 HEAD~2 后才能执行。

（3）破坏性参数的风险控制。git reset --hard 会同时清空暂存区和工作区的未提交改动，执行前要用 git status 确认状态。若误操作，可通过 git reflog 找到原提交哈希后用 git reset --hard <哈希> 恢复。

（4）删除文件的两种结果。文件被 git add 后直接 git rm 会报错，需要用 --cached 保留本地文件或 -f 强制删除，两个选项对应不同的业务需求，不能在操作中混用。

## 3  开发计划

实践按“环境准备、分关实现、整体验证、文档与提交”四个阶段推进，计划周期为 2026 年 12 月 14 日至 12 月 24 日，各阶段安排如表 1 所示。

**表 1  实践开发计划**

| 阶段 | 时间 | 主要工作 | 使用工具 | 产出 |
| --- | --- | --- | --- | --- |
| 环境准备 | 12-14 | 阅读实训要求，整理四关知识点，编写仓库复现脚本 | 头歌平台、Git、PowerShell | 原题与答案整理、setup_training.ps1 |
| 第 1 关 | 12-14 | 撤销最近一次提交并提交平台评测 | Git、头歌平台 | step1/4-1.sh |
| 第 2 关 | 12-15 | 分析版本引用写法，回到第一次提交 | Git、头歌平台 | step2/4-2.sh |
| 第 3 关 | 12-15 | 丢弃未暂存的工作区修改 | Git、头歌平台 | step3/4-3.sh |
| 第 4 关 | 12-15 | 从版本库删除文件并保留工作区文件 | Git、头歌平台 | step4/4-4.sh |
| 文档整理 | 12-24 | 撰写实验报告，整理 README 和说明文档 | Markdown、Word | 实验报告、README.md |
| 远程提交 | 12-24 | 按提交规范分阶段提交并推送至 GitHub | Git、GitHub | gitTraining 仓库 |

管理策略上采用“一关一提交”的里程碑控制，每完成一个关卡立即提交一次，使每次提交只包含单一任务的改动，便于回溯与检查；每步操作后用 git status、git log 核对状态；对涉及 --hard、删除等破坏性操作先确认再执行；单人线性开发不额外引入分支，保持历史简洁。

## 4  软件配置计划

### 4.1 目录结构与命名规范

仓库按“关卡脚本、文档资料、辅助脚本”分区存放：step1/4-1.sh 至 step4/4-4.sh 为四关答案脚本，命名沿用平台给定的“关号-序号.sh”格式，脚本内部保留 Begin/End 标记；docs/ 目录存放原题整理与实验报告的 Markdown、Word 版本；demo/setup_training.ps1 用于复现初始仓库；scripts/push_to_github.ps1 用于远程仓库推送；根目录 .gitignore 忽略办公软件临时文件、Python 缓存和本地演示目录。目录名使用小写英文，文档使用“主题_类型”中文命名。

### 4.2 编码规范

源码与文档统一采用 UTF-8 编码，Shell 脚本使用 LF 换行；PowerShell 脚本统一使用 ASCII 字符，避免 Windows PowerShell 5.1 按本地代码页解析无 BOM 的 UTF-8 文件造成语法错误。提交前查看 git diff 与 git status，确保不包含临时文件、缓存文件和无关改动。

### 4.3 分支管理规范

本次实践为单人线性任务，采用单分支策略，所有提交直接位于 main 分支，不创建功能分支和发布分支；若后续扩展多主题实训，再按 feature/<任务名> 创建分支并通过合并请求合入 main。

### 4.4 提交规范

提交信息采用“动词+对象”的中文短句，一关一提交、一类文档一提交，使 git log 能直接反映实践进度：初始化仓库，整理实训题目与答案；完成第1关：回到前一次提交；完成第2关：回到指定提交；完成第3关：撤销修改；完成第4关：删除文件；添加实验报告；添加 README 和辅助脚本。每次提交后用 git log --oneline 核对结果，确认提交历史清晰可读。

## 5  测试计划

### 5.1 测试任务

本实践没有独立的业务代码，测试对象为四个关卡脚本和复现脚本，按功能测试方式逐关验证命令的执行效果，覆盖正常路径与易错路径：提交历史变化、工作区与暂存区状态、文件是否存在、错误引用的报错信息。具体任务包括：环境复现测试，检查 setup_training.ps1 生成的仓库是否与平台初始状态一致；分关功能测试，逐关核对 git log、git status 和目录文件；异常路径测试，验证 HEAD-2 等错误写法的表现；平台评测，检查四关脚本能否通过头歌的自动评测。

### 5.2 测试工具与测试规范

测试工具使用 Git 2.56.0 命令行、Windows PowerShell 和头歌平台自动评测，不引入额外测试框架，测试命令即实验命令本身。测试规范要求：每条用例记录“前置条件、操作步骤、预期结果、实际结果、结论”；测试前后执行 git log --oneline 和 git status 留痕；出现与预期不符的现象时，先通过报错信息定位原因，修正后重新执行全部相关用例，确保结果可重复。

### 5.3 测试用例设计

**表 2  测试用例**

| 编号 | 测试项 | 前置条件 | 操作 | 预期结果 | 结论 |
| --- | --- | --- | --- | --- | --- |
| T1 | 初始环境 | 无 | 运行 demo/setup_training.ps1 | master 分支 3 次提交，工作区有 helloGit1、helloGit2、helloGit3 | 通过 |
| T2 | 第 1 关 | 初始环境 | git revert HEAD | 新增 1 条 Revert 提交，历史共 4 条，helloGit3 被移除 | 通过 |
| T3 | 第 2 关 | 初始环境 | git reset --hard HEAD~2 | 历史仅剩第 1 次提交，工作区只有 helloGit1 | 通过 |
| T4 | 第 3 关 | helloGit 修改但未暂存 | git checkout -- helloGit | 工作区修改被丢弃，文件恢复为 HEAD 版本 | 通过 |
| T5 | 第 4 关 | helloGit 已提交 | git rm --cached helloGit | 文件移出暂存区，本地 helloGit 仍保留 | 通过 |
| T6 | 错误引用 | 初始环境 | git reset --hard HEAD-2 | 提示 ambiguous argument，改为 HEAD~2 后成功 | 修正后通过 |
| T7 | 平台评测 | 四关脚本已填写 | 提交头歌平台评测 | 第 1 关评测通过，耗时 0.13 S，内存 14.64 MB | 通过 |

## 6  实施情况

### 6.1 功能设计方案及完成情况

四关按平台要求逐关实现，每关只需在脚本的 Begin/End 星号线内填写命令，完成情况如表 3 所示。

**表 3  关卡完成情况**

| 关卡 | 任务要求 | 实现命令 | 完成情况 |
| --- | --- | --- | --- |
| 第 1 关 | 撤销最近一次提交 | git revert HEAD | 已完成 |
| 第 2 关 | 回到第一次提交的版本 | git reset --hard HEAD~2 | 已完成 |
| 第 3 关 | 丢弃 helloGit 未暂存的修改 | git checkout -- helloGit | 已完成 |
| 第 4 关 | 从版本库删除 helloGit 但保留工作区文件 | git rm --cached helloGit | 已完成 |

各关脚本核心命令如下（以第 1 关为例，其余关卡结构相同）：

```bash
# step1/4-1.sh
#进入gitTraining
cd gitTraining
#请在下方Begin至End星号线内填写git命令以撤销最近一次提交
#********** Begin **********#
git revert HEAD
#********** End **********#
```

其余三关 Begin/End 之间的命令依次为：git reset --hard HEAD~2、git checkout -- helloGit、git rm --cached helloGit。

### 6.2 运行结果

第 1 关执行 git revert HEAD 后，仓库新增一条反向提交，提交历史由 3 条变为 4 条，helloGit3 被移除，前三次提交完整保留。第 2 关执行 git reset --hard HEAD~2 后，HEAD 指向第一次提交，历史仅剩 1 条，工作区只保留 helloGit1。第 3 关执行 git checkout -- helloGit 后，未暂存的错误修改被丢弃，git status 显示工作区干净。第 4 关执行 git rm --cached helloGit 后，helloGit 从暂存区移除，磁盘上的文件仍然存在并变为未跟踪状态，提交后该删除写入提交历史。

### 6.3 测试情况与修正结果

按第 5 章用例执行，T1 至 T7 全部符合预期。头歌平台第 1 关评测记录为：评测通过，代码修改行数 1，评测耗时 0.13 S，内存消耗 14.64 MB，评测时间 2026-12-14 18:31。测试过程中有一处修正：第 2 关最初将引用写成 git reset --hard HEAD-2，Git 无法解析该参数并报 ambiguous argument，按用例 T6 改为 HEAD~2 后执行成功，四关脚本最终均采用正确写法。

### 6.4 软件代码提交情况

全部成果已提交到 GitHub 仓库 https://github.com/wisly325/gitTraining，main 分支共 7 次提交，记录如表 4 所示。

**表 4  提交记录**

| 序号 | 提交时间 | 提交信息 | 主要内容 |
| --- | --- | --- | --- |
| 1 | 2026-12-14 18:34 | 初始化仓库，整理实训题目与答案 | .gitignore、docs/头歌Git实训_原题与答案.md |
| 2 | 2026-12-14 18:36 | 完成第1关：回到前一次提交 | step1/4-1.sh |
| 3 | 2026-12-15 20:11 | 完成第2关：回到指定提交 | step2/4-2.sh |
| 4 | 2026-12-15 20:24 | 完成第3关：撤销修改 | step3/4-3.sh |
| 5 | 2026-12-15 20:39 | 完成第4关：删除文件 | step4/4-4.sh |
| 6 | 2026-12-24 20:16 | 添加实验报告 | docs/Git实训_实验报告.md、.docx |
| 7 | 2026-12-24 21:08 | 添加 README 和辅助脚本 | README.md、demo/setup_training.ps1、scripts/push_to_github.ps1 |

## 7  实施过程问题记录与分析

实践过程中共记录 5 个问题，涉及版本引用语法、命令语义选择、破坏性参数使用、暂存区状态和脚本编码，具体如表 5 所示。

**表 5  问题记录与分析**

| 编号 | 问题现象 | 原因分析 | 处理方法 |
| --- | --- | --- | --- |
| P1 | 第 2 关执行 git reset --hard HEAD-2 报错 ambiguous argument | Git 使用 ~ 或 ^ 表示祖先提交，连字符不符合引用语法 | 改为 git reset --hard HEAD~2（等价于 HEAD^^），成功回到第一次提交 |
| P2 | 对 revert 与 reset 的回退结果存在混淆 | git revert 生成反向提交、保留历史；git reset --hard 移动 HEAD 并丢弃后续提交，两者语义不同 | 对照 git log 输出区分两种效果，第 1 关按平台要求使用 git revert HEAD，并记录 reset --hard HEAD~1 的备选方案 |
| P3 | 担心 reset --hard 丢弃提交后无法找回 | --hard 同时清空暂存区与工作区，后续提交从当前分支移除 | 操作前用 git status 确认状态；误操作时通过 git reflog 找到原提交哈希，再用 git reset --hard <哈希> 恢复 |
| P4 | 文件加入暂存区后直接 git rm 报错 | 暂存区中的修改与工作区文件不一致，Git 拒绝直接删除 | 按需求选择 git rm --cached（保留工作区文件）或 git rm -f（强制删除），第 4 关采用 --cached |
| P5 | 复现脚本在 Windows PowerShell 中报“意外的标记”语法错误 | Windows PowerShell 5.1 按本地代码页读取无 BOM 的 UTF-8 脚本，中文提示被错误解码，破坏了引号配对 | 将脚本中的提示信息改为 ASCII 英文输出，重新运行通过 |

分析：这五个问题分别对应版本回退操作的几个关键边界。P1 是引用语法问题，P2 是命令语义问题，P3 是破坏性操作的安全边界，P4 是暂存区与工作区的差异，P5 是脚本编码兼容问题。解决过程中通过报错信息定位原因、结合 git log 与 git status 观察状态变化，比直接记忆命令更有效，也说明了查阅 Git 官方文档和坚持小步验证的重要性。

## 8  任务总结

本次软件工程实践（一）完成了头歌《Git 分布式管理——日志和版本回退》四关实训，形成了四份可运行的答案脚本、一套可复现的本地练习环境、一篇原题与答案整理、一份符合模板要求的实验报告，以及一个包含完整提交记录的 GitHub 仓库。

主要收获如下：一是建立了工作区、暂存区、版本库的三层模型，能够判断每条 Git 命令作用于哪一层、是否改写提交历史；二是掌握了 git log、git revert、git reset（--soft/--mixed/--hard）、git checkout --、git rm --cached 等命令的用法和场景，尤其是 revert 与 reset 在协作开发中的取舍；三是养成了用 git status、git log、git reflog 验证操作结果的习惯，对 --hard 一类破坏性命令坚持先确认后执行；四是完整经历了任务分析、计划安排、规范约定、分阶段提交和远程托管的过程，对软件工程的过程管理有了直观认识。

不足与改进方向：目前仅使用 main 单分支线性提交，后续需要练习分支创建、合并冲突处理、rebase 和打标签等协作流程；测试以手工命令和平台评测为主，后续可将测试用例整理成自动化脚本进行回归验证；文档记录也应在实践过程中及时完成，避免事后集中补充造成细节遗漏。

## 9  参考文献

[1] Git 官方文档. git-log(1)、git-revert(1)、git-reset(1)、git-rm(1)[EB/OL]. https://git-scm.com/docs, 2026-12.

[2] Chacon S, Straub B. Pro Git: Everything You Need to Know About Git[M]. 2nd ed. New York: Apress, 2014.

[3] Pro Git 中文版[EB/OL]. https://git-scm.com/book/zh/v2, 2026-12.

[4] 头歌实践教学平台. Git 分布式管理——日志和版本回退[EB/OL]. https://www.educoder.net, 2026-12.

[5] 张海藩, 牟永敏. 软件工程导论[M]. 6 版. 北京: 清华大学出版社, 2013.
