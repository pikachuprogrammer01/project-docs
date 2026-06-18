# project-docs

让 AI Agent 自动生成高质量项目文档的 Claude Skill。

> 支持 Git 提交信息、项目 README、子目录文档、部署手册、API 文档、CHANGELOG 等全场景文档写作。

---

## ✨ 功能介绍

`project-docs` 是一个跨项目通用的文档写作技能，适用于任何语言/框架的软件项目。当 Claude 加载此 Skill 后，可以自动：

- **编写规范的 Git Commit Message** — 遵循 Conventional Commits 规范
- **生成项目 README** — 自动分析技术栈、目录结构、生成专业文档
- **为每个子目录编写 README** — 批量文档化，保持项目结构清晰
- **撰写操作文档** — 部署文档、API 文档、配置文档
- **整理项目亮点与难点** — 技术总结、复盘文档
- **生成 CHANGELOG** — 基于提交历史自动生成版本日志

### 触发关键词

在与 Claude 对话时，以下关键词会自动激活此 Skill：

`commit`、`提交信息`、`README`、`文档`、`docs`、`目录结构文档`、`项目总结`、`操作手册`、`部署文档`、`难点亮点`、`changelog`

---

## 📦 安装

### 方式一：一键脚本安装（Claude Code 终端版）

**Mac / Linux:**
```bash
curl -sL https://raw.githubusercontent.com/pikachuprogrammer01/project-docs/main/install.sh | bash
```

**Windows (PowerShell):**
```powershell
irm https://raw.githubusercontent.com/pikachuprogrammer01/project-docs/main/install.ps1 | iex
```

脚本会自动：
- 克隆仓库
- 将 `.skill` 文件转换为 Claude Code 可用的 `SKILL.md` 格式
- 安装到 `~/.claude/skills/project-docs/`
- 自动备份旧版本（如果已存在）

安装完成后，**重启 Claude Code** 或开启新对话即可使用。

---

### 方式二：手动安装（Claude Code 终端版）

```bash
# 1. 克隆仓库
git clone https://github.com/pikachuprogrammer01/project-docs.git /tmp/project-docs

# 2. 创建 skill 目录
mkdir -p ~/.claude/skills/project-docs

# 3. 复制为 SKILL.md
cp /tmp/project-docs/project-docs.skill ~/.claude/skills/project-docs/SKILL.md

# 4. 清理
rm -rf /tmp/project-docs
```

---

### 方式三：Claude.ai 网页/桌面版导入

1. 下载仓库中的 `project-docs.skill` 文件
2. 打开 [claude.ai](https://claude.ai) 或 Claude 桌面应用
3. 点击左侧 **Customize（客制化）** → **Skills**
4. 点击 **Import Skill** 或 **Upload .skill file**
5. 选择下载的 `project-docs.skill` 文件
6. 点击 **Copy to your skills** 完成导入

> ⚠️ **注意**：Claude.ai 网页版需要 **Pro/Team/Enterprise** 订阅才能使用 Skill。

---

## 🚀 使用

### 验证安装

在 Claude Code 终端中输入：
```bash
/skills
```

或在对话中问：
> "你会写项目文档吗？"

如果 Claude 能识别并列出 `project-docs`，说明安装成功。

---

### 使用示例

**1. 生成 Git 提交信息**
> "帮我写个 commit message，这次修改了用户登录的 JWT 验证逻辑"

**2. 生成项目 README**
> "为这个项目生成一个 README"

**3. 批量生成子目录文档**
> "为所有子目录都生成 README"

**4. 撰写部署文档**
> "写一份部署文档，说明如何把这个项目部署到生产环境"

**5. 生成 CHANGELOG**
> "根据最近的提交生成 CHANGELOG"

---

## 📁 仓库结构

```
project-docs/
├── project-docs.skill      # Claude.ai 网页版使用的 Skill 文件
├── install.sh              # Mac/Linux 一键安装脚本
├── install.ps1             # Windows 一键安装脚本
└── README.md               # 本文件
```

> 由于 Claude Code 终端版和 Claude.ai 网页版使用不同的 Skill 格式，本仓库同时提供两种支持：
> - `.skill` 文件 → 供 Claude.ai 直接导入
> - `install.sh` / `install.ps1` → 自动转换为终端版格式并安装

---

## ⚙️ 技术细节

### Skill 工作原理

`project-docs` 在加载后会：

1. **自动收集项目信息** — 分析目录结构、技术栈、配置文件
2. **路由到对应参考文档** — 根据任务类型读取 `references/` 下的模板
3. **遵循写作规范** — 确保命令可执行、版本号准确、格式标准
4. **批量模式支持** — 多文档生成时先列计划，再逐一生成

### 支持的文档类型

| 文档类型 | 参考模板 | 说明 |
|---------|---------|------|
| Git Commit | `references/git-commit.md` | Conventional Commits 规范 |
| 项目 README | `references/readme-structure.md` | 技术栈分析 + 结构说明 |
| 子目录 README | `references/readme-structure.md` | 目录职责说明 |
| 操作/部署文档 | `references/doc-types.md` | 部署步骤、环境配置 |
| 项目总结 | `references/doc-types.md` | 亮点、难点、复盘 |
| CHANGELOG | `references/doc-types.md` | 版本日志 |

---

## 📝 注意事项

- **Claude Code 终端版**：Skill 安装到 `~/.claude/skills/` 后自动生效
- **Claude.ai 网页版**：需要 Pro 及以上订阅才能使用 Skill
- **更新 Skill**：重新运行安装脚本即可，旧版本会自动备份
- **冲突处理**：如果已存在同名 Skill，脚本会自动备份到 `.backup-project-docs-时间戳`

---

## 📄 License

MIT

---

## 🤝 贡献

欢迎提交 Issue 或 PR 改进此 Skill。如果你有常用的文档模板或写作规范，可以分享到 `references/` 目录。
