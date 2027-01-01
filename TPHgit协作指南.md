# TPH 协作指南（VSCode + 内置 Git）
HELLO,TPH。
本文档说明如何用 **VS Code 及其内置 Git 功能** 参与本 mod 的协作开发。

## 0. 仓库信息

| 项目 | 说明 |
|---|---|
| 远程仓库 | `https://github.com/viola-114/hoi4-TPH` |
| 主分支 | `main`（保护分支，只有维护者合并） |
| 仓库大小 | 约 530 MB，首次 clone 需要耐心等待 |
| 对象格式 | sha256，**要求 Git 2.29 及以上** |
| 协作方式 | 合作者 Fork + 分支 + Pull Request（PR），审核后由维护者合并 |

**核心原则：** 合作者不直接改 `main`，所有改动通过 PR 提交，维护者审核后再合并到 `main`。

## 1. 前置准备

### 1.1 安装 Git

- Windows 下载 Git for Windows：<https://git-scm.com/download/win>
- 安装后在终端验证版本：

```powershell
git --version
```

- 必须是 **2.29 或更高版本**。本仓库是 sha256 格式，旧版 Git 会报 `fatal: unsupported object format`。

### 1.2 准备 GitHub 账号

- 注册并登录 GitHub。
- 确保 Git 提交身份和 GitHub 账号一致（见 2.4）。

### 1.3 安装 VS Code

- 下载：<https://code.visualstudio.com/>
- VS Code **自带 Git 集成**，只要系统装了 Git 就能用，不需要额外插件。
- 可选安装：
  - **GitHub Pull Requests**（官方扩展）：在 VS Code 里直接查看、评论、合并 PR
  - **GitLens**：增强历史查看

### 1.4 确认 VS Code 能找到 Git

打开 VS Code，按 `Ctrl+Shift+P` 输入 `Git: Show Git Output`，或在底部打开终端输入 `git --version`。如果找不到 Git，在设置里把 `git.path` 指向 `git.exe`。

## 2. 首次加入项目（合作者）

### 2.1 Fork 仓库

1. 打开 <https://github.com/viola-114/hoi4-TPH>
2. 点击右上角 **Fork**，把仓库复制到自己账号下，得到 `https://github.com/<你的用户名>/hoi4-TPH`

### 2.2 克隆到本地

**方式 A：VS Code 图形界面（推荐）**

1. 按 `Ctrl+Shift+P`，输入 `Git: Clone`
2. 输入你自己 fork 的地址：`https://github.com/<你的用户名>/hoi4-TPH.git`
3. 选择本地保存目录
4. 选择「Open」，打开克隆好的文件夹

**方式 B：终端**

```powershell
git clone https://github.com/<你的用户名>/hoi4-TPH.git
```

等克隆完成（约 530 MB，视网络 1~10 分钟）。

### 2.3 关联上游仓库

在 VS Code 里打开终端（`` Ctrl+` ``），执行：

```powershell
git remote add upstream https://github.com/viola-114/hoi4-TPH.git
git remote -v
```

`origin` 是你的 fork，`upstream` 是主仓库。以后从 `upstream` 同步别人的改动，往 `origin` 推自己的分支。

### 2.4 设置提交身份与换行符

```powershell
git config user.name "你的名字"
git config user.email "你的GitHub邮箱"
git config core.autocrlf false
```

- `user.name`、`user.email` 用于提交署名，邮箱建议配成 GitHub 账号绑定的邮箱
- **`core.autocrlf false` 必须设置**，否则 Git 会改换行符，可能弄坏 HOI4 的本地化文件

### 2.5 验证环境

```powershell
git status
git log --oneline -3
```

能正常看到 `main` 分支和提交记录就说明环境没问题。

## 3. 日常修改流程（VS Code 内置 Git）

### 3.1 先同步最新代码

每次改代码前，先把 `main` 更新到上游最新，避免后面的冲突：

```powershell
git fetch upstream
git checkout main
git merge upstream/main
```

VS Code 里也可以：在「源代码管理」面板右上角 `...` 菜单 → **Pull, Push** → **Fetch**，或在左侧「源代码管理」面板查看远程分支。

### 3.2 创建自己的分支

不要直接在 `main` 上改。在 VS Code 底部状态栏点击当前分支名（默认是 `main`），选择 **Create new branch**，输入分支名，比如：

```
地图-修正xx地块
事件-新增xx事件
本地化-修错别字
```

或者终端执行：

```powershell
git checkout -b 地图-修正xx地块
```

### 3.3 修改文件

用 VS Code 直接编辑文件，保存（`Ctrl+S`）。

改完会在左侧 **源代码管理** 面板（`Ctrl+Shift+G`）看到改动列表：

- 绿色 `U`：新文件
- 黄色 `M`：修改
- 红色 `D`：删除

### 3.4 暂存并提交

1. 在「源代码管理」面板，把要提交的文件点 `+` 暂存（或点「更改」旁边的 `+` 暂存全部）
2. 在上方输入提交信息，描述改了什么（例：`地图：修正某某地块的归属`）
3. 按 `Ctrl+Enter` 提交，或点对勾按钮

终端等价命令：

```powershell
git add -A
git commit -m "地图：修正某某地块的归属"
```

### 3.5 推送到自己的 fork

点击「源代码管理」面板右上角 `...` → **Push**（或底部状态栏的同步图标）。

终端等价命令：

```powershell
git push origin 地图-修正xx地块
```

### 3.6 创建 Pull Request

1. 打开 GitHub，进入你 fork 的页面（或你刚推送分支后页面上的提示条）
2. 点击 **Compare & pull request**
3. 确认：
   - base repository：`viola-114/hoi4-TPH`，base 分支：`main`
   - head repository：你的 fork，compare 分支：你刚推的分支
4. 写清标题和说明（改了什么、为什么改、测试过什么），点 **Create pull request**

### 3.7 按审核意见继续改

如果维护者在 PR 里提了意见：

- 直接在你本地的同一分支继续修改
- 再次 `git add`、`git commit`、`git push`
- 推送后 PR 会自动更新，不需要重新开一个 PR

## 4. 审核与合并（维护者）

### 4.1 查看 PR

- GitHub 网页：打开 PR → **Files changed** 逐个文件看 diff，可点击行号旁 `+` 写评论
- VS Code：装 **GitHub Pull Requests** 扩展，在左侧「PR」面板里点开 PR，可以查看改动、写评论、合并
- 需要本地验证时，可以拉取对方分支：

```powershell
git fetch https://github.com/<对方用户名>/hoi4-TPH.git 分支名
git checkout FETCH_HEAD
```

### 4.2 审核要点

- 改动是否只涉及对方负责的部分，有没有误删文件
- 本地化 `.yml` 是否还是 **UTF-8 with BOM**，中文有没有变成问号
- 新增/修改的 state、地块编号、战略区域是否与 `definition.csv`、省文件目录一致
- 有没有意外提交大文件（`.pdn`、`.bmp`、`.dds` 等）
- 能在游戏里跑通再合并

### 4.3 合并

在 PR 页面点 **Merge pull request** → **Confirm merge**。可选：

- **Create a merge commit**：保留完整提交历史（推荐）
- **Squash and merge**：把多个提交压成一个
- **Rebase and merge**：线性历史

不想合并就点 **Close pull request** 或要求对方修改。

### 4.4 同步到本地

合并后，维护者本地：

```powershell
git fetch origin
git pull origin main
```

然后确认没有未提交改动，需要时再 `git push origin main`。

## 5. 冲突处理

### 5.1 为什么冲突

多人改了同一个文件的同一行，Git 不知道留哪一个。提前同步上游、小步提交可以大幅减少冲突。

### 5.2 解决文本冲突

VS Code 会把冲突文件标成红色，打开后可以选择：

- **Accept Current Change**：保留当前分支（你的）
- **Accept Incoming Change**：保留合并进来的
- **Accept Both Changes**：两边都保留
- 或手动编辑删除 `<<<<<<<`、`=======`、`>>>>>>>` 标记

改完保存，重新暂存、提交：

```powershell
git add 冲突文件
git commit
```

### 5.3 二进制文件冲突

图片、`.bmp`、`.dds`、`.pdn` 等无法自动合并，必须二选一：

```powershell
git checkout --ours 文件    # 用我的
git checkout --theirs 文件  # 用对方的
```

或者直接找对方确认后重做。**建议按目录分工，避免多人同时改同一个二进制文件。**

## 6. HOI4 项目特别注意

1. **本地化编码**：`localisation/**/*.yml` 必须是 **UTF-8 with BOM**。VS Code 默认保存 UTF-8 无 BOM，另存时注意右下角编码选择「UTF-8 with BOM」，或者只做小改动、不要整体重存。
2. **换行符**：保持 `core.autocrlf false`，不要用会批量转换换行的编辑器插件。
3. **大文件**：`map/*.bmp`、`*.dds`、`*.pdn` 每次改动都会让仓库永久变大。不要提交临时备份文件、PS 工程文件；改了图片尽量一次到位。
4. **不要强推**：合作者不要对 `main` 用 `--force`；如果 push 被拒，先同步上游再推。
5. **文件名**：保持原样，注意大小写（有些系统大小写敏感）。

## 7. 命令速查

| 操作 | 终端命令 | VS Code |
|---|---|---|
| 克隆 | `git clone <地址>` | `Ctrl+Shift+P` → Git: Clone |
| 查看状态 | `git status` | 源代码管理面板 |
| 新建分支 | `git checkout -b 分支名` | 左下角分支名 → Create new branch |
| 切换分支 | `git checkout 分支名` | 左下角分支名 → 选择分支 |
| 同步上游 | `git fetch upstream` + `git merge upstream/main` | 源代码管理 → Fetch/Pull |
| 暂存全部 | `git add -A` | 更改旁 `+` |
| 提交 | `git commit -m "说明"` | 输入信息 → `Ctrl+Enter` |
| 推送 | `git push origin 分支名` | 右上角 `...` → Push |
| 拉取 | `git pull origin main` | 状态栏同步图标 |
| 看历史 | `git log --oneline` | 时间线视图 |

## 8. 常见问题

**Q：clone 很慢或失败？**
A：仓库约 530 MB。换稳定网络重试；临时可以先浅克隆看一下（不能直接用于后续推送）：

```powershell
git clone --depth 1 <地址>
```

完整参与协作仍需完整克隆。

**Q：报错 `fatal: unsupported object format`？**
A：Git 版本太旧，升级到 2.29 以上。

**Q：push 被拒绝 `rejected ... non-fast-forward`？**
A：先同步上游：`git fetch upstream`、`git merge upstream/main`，解决冲突后再推。

**Q：中文变成问号或乱码？**
A：检查文件是否丢掉了 UTF-8 BOM，以及有没有经过 `autocrlf` 转换。用 VS Code 右下角编码设置改回 `UTF-8 with BOM`。

**Q：我误提交了大文件/临时文件怎么办？**
A：不要自己 `--force` 整理，先联系维护者处理。

**Q：我想直接在 main 上改？**
A：不行，请开分支走 PR。`main` 由维护者合并。

## 9. 协作约定

- 一个 PR 只做一件事，标题写清楚，说明里写清楚改了什么、动了哪些文件
- 提交信息统一用中文简短描述，例：`地图：修正xx地块归属`、`事件：新增xx事件`
- 改之前先同步 `upstream/main`，改完马上推送，避免本地长期积压
- 大文件、地图类改动先和别人打招呼，避免冲突
- 有疑问直接在 PR 里评论，或找维护者沟通
