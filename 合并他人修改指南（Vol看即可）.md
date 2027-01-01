# 合并他人修改指南

给维护者用的：别人通过 Fork + PR（Pull Request）把修改交上来，你需要审核、测试、合并进 `main`。
协作者也适用第 6 节——把自己 fork 同步到上游最新。
| 项目 | 说明 |
|---|---|
| 主仓库 | `https://github.com/viola-114/hoi4-TPH` |
| 主分支 | `main`（只有维护者能更新） |
| 合并方式 | 审核 PR → 测试 → 合并进 main |

---

## 1. 先看 PR 再决定怎么合

打开 PR → **Files changed** 逐个文件看 diff，重点看：

- 改了哪些文件，是不是只改了他说要改的东西
- 有没有误删文件、误改别人负责的目录
- 本地化 `.yml` 还是不是 **UTF-8 with BOM**，中文有没有变成问号
- state（省份）/ 地块编号 / 战略区域和 `map/definition.csv`、省文件目录对得上不
- 有没有带进来 `.pdn`、临时备份、大文件
- 提交历史干不干净（一堆乱提交就考虑 Squash）

看完先想清楚用哪种合并方式（见第 2 节）。

---

## 2. 三种合并方式怎么选

网页上点 **Merge pull request** 前有个下拉框：

| 方式 | 效果 | 什么时候用 |
|---|---|---|
| **Create a merge commit** | 保留对方所有提交 + 一个合并提交，历史最完整 | 推荐，想看清谁改了什么 |
| **Squash and merge** | 把该 PR 压成 1 个提交 | 对方提交太碎、信息乱、小改动 |
| **Rebase and merge** | 把对方提交线性接在 main 后面 | 想要干净直线历史、不要合并点 |

现在仓库历史很干净（单个 `Initial commit` 地基），三种都行，一般用 Merge commit 或 Squash 即可。

---

## 3. 最简单：网页直接合并

1. 打开 PR
2. 先看 **Files changed**
3. 没问题就点 **Merge pull request** → 选合并方式 → **Confirm merge**
4. 可选勾 **Delete branch**，把对方 fork 的分支删掉
5. 本地同步：

```powershell
git fetch origin
git checkout main
git pull origin main
```

VS Code 里直接点左下角状态栏的同步图标也行。

合并后本地看到 `git log --oneline -5` 里多了对方的提交，就说明进了 `main`。

> 如果网页提示有冲突（This branch has conflicts），不能直接合，走第 5 节。

---

## 4. 稳妥：先拉到本地试玩再合并

改地图、脚本、事件这种最好先在本地跑一遍游戏再合。

**第一步：把对方的分支拿到本地**

对方 fork 的地址是 `https://github.com/<对方用户名>/hoi4-TPH.git`：

```powershell
git fetch https://github.com/<对方用户名>/hoi4-TPH.git <分支名>:review-<分支名>
git checkout review-<分支名>
```

如果对方直接推到了本仓库的分支：

```powershell
git fetch origin <分支名>:review-<分支名>
git checkout review-<分支名>
```

**第二步：看改动**

```powershell
git log main..HEAD --oneline      # 这个分支多了哪些提交
git diff main...HEAD --stat       # 改了哪些文件
git diff main...HEAD -- 文件名    # 看具体改动
```

**第三步：跑游戏测试**

重点：能进游戏、没报错、中文没变问号、地图/国策/事件显示正常。

**第四步：测试通过后合并**

方式 A——回到 GitHub 网页点合并（推荐），然后本地同步：

```powershell
git checkout main
git fetch origin
git pull origin main
```

方式 B——直接本地合并并推送：

```powershell
git checkout main
git fetch origin
git pull origin main
git merge --no-ff review-<分支名> -m "合并 <对方名字> 的修改：<改了啥>"
git push origin main
```

**第五步：收尾**

```powershell
git branch -d review-<分支名>
git fetch --prune
```

如果测试没过：在 PR 里写清楚问题让对对方改，或者直接关掉 PR，**不要合并**。放弃本地试的那条分支：

```powershell
git checkout main
git branch -D review-<分支名>
```

---

## 5. 冲突怎么处理

**合并时提示冲突**（网页显示 Cannot merge，或本地 `git merge` 报 `CONFLICT`）：

文本文件（`txt`、`yml`、`gui`、`gfx`）：

1. VS Code 会把冲突文件标红，打开后点 **Accept Current Change** / **Accept Incoming Change** / **Accept Both Changes**，或者手动改掉 `<<<<<<<` `=======` `>>>>>>>` 标记
2. 改完保存，暂存提交：

```powershell
git add 冲突文件
git commit
```

二进制文件（`.bmp`、`.dds`、`.pdn`、`.ogg` 等，Git 没法自动合）：

```powershell
git checkout --ours  文件   # 用当前 main 的
git checkout --theirs 文件  # 用对方分支的
git add 文件
git commit
```

或者找对方沟通后重做。**地图图片这类大文件尽量按区域分工，别多人同时改。**

本地合并途中想放弃，恢复干净：

```powershell
git merge --abort
```

**本地化 yml 冲突特别提醒**：解决完冲突后用编辑器确认右下角编码是 **UTF-8 with BOM**，别让 VS Code 存成无 BOM，否则中文会变问号。

减少冲突的办法：合并前先 `git pull origin main`，让对方也先同步上游再改。

---

## 6. 合并后，协作者怎么同步到自己的 fork

合并完成后，对方的 fork 还是旧的。让他：

1. 打开自己 fork 页面，点 **Sync fork** → **Update branch**，或
2. 本地：

```powershell
git fetch upstream
git checkout main
git merge upstream/main
git push origin main
```

给他自己正在做的分支也接上最新 main：

```powershell
git checkout <自己的分支>
git merge main
```

---

## 7. 对方没开 PR，直接把修改给了你

**给的是文件**（微信/QQ 发的压缩包、直接发文件）：

1. `git status` 确认本地干净，先提交或 stash 自己的改动
2. 把文件覆盖进对应目录
3. **不要直接全提交**，在 VS Code **源代码管理** 包里逐个看 diff，确认只改了该改的
4. 确认没问题再提交并推送：

```powershell
git add -A
git commit -m "合并 <对方名字> 的修改：<改了啥>"
git push origin main
```

**给的是补丁文件（.patch / .diff）**：

```powershell
git apply 补丁文件
```

应用后同样 `git status`、`git diff` 检查一遍再提交。

**给的是分支**：按第 4 节 fetch 下来，先看再合。

---

## 8. 合并提交信息怎么写

```powershell
git merge --no-ff review-xxx -m "合并 <对方名字> 的 <分支>：<一句话改了啥>"
```

例：

```
合并 张三 的地图修正：补上 999 省份的三块地
合并 李四 的事件修改：修好事件触发条件
```

---

## 9. 合并后检查清单

- [ ] `git status` 干净，没有半截未提交的改动
- [ ] `git log --oneline -5` 看得到对方的提交
- [ ] 游戏能启动、没崩、error.log 没新报错
- [ ] 本地化中文没变问号，BOM 还在
- [ ] 没有 `.pdn`、临时文件、备份文件被带进来
- [ ] 推送成功，`git ls-remote origin refs/heads/main` 和本地 `git rev-parse HEAD` 对得上
- [ ] 对方的分支已经删除或通知对方更新

---

## 10. 命令速查

| 要做的事 | 命令 |
|---|---|
| 看别人的 PR 改了啥 | 网页 Files changed，或本地 `git diff main...HEAD` |
| 拉对方 fork 的分支 | `git fetch https://github.com/<对方>/hoi4-TPH.git 分支名:review-分支名` |
| 拉本仓库的分支 | `git fetch origin 分支名:review-分支名` |
| 看分支比 main 多哪些提交 | `git log main..HEAD --oneline` |
| 本地合并一个分支 | `git merge --no-ff review-分支名 -m "说明"` |
| 合并后推上去 | `git push origin main` |
| 放弃这次合并 | `git merge --abort` |
| 删本地试的分支 | `git branch -d review-分支名` |
| 清理已删的远端分支引用 | `git fetch --prune` |
| 本地补丁 | `git apply 文件.patch` |
| 核对远端和本地一致 | `git ls-remote origin refs/heads/main` + `git rev-parse HEAD` |

---

## 11. 常见问题

**Q：网页上 PR 显示冲突怎么办？**
A：让作者把 `main` 合并到他分支解决冲突，或者你本地 checkout 他的分支解完再推回去。

**Q：合并后对方说看不到我的修改？**
A：他 fork 没同步。点 **Sync fork**，或 `git fetch upstream && git merge upstream/main`。

**Q：不小心合错了怎么办？**
A：只要还没推到远端，`git reset --hard 回到合并前的提交`；已经推了就在 GitHub 上 revert 那个 merge commit，别直接强推覆盖别人的提交。

**Q：本地试玩的分支删不掉？**
A：说明它还没合进 main。确定不要了用 `git branch -D 分支名`（大写 D 强删）。

**Q：想让某人一起来维护怎么办？**
A：GitHub 仓库 Settings → Collaborators 加人，他就能直接推分支到本仓库；但主分支合并顺序还是你把关，别让他直接推 main。
