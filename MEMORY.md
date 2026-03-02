# MEMORY.md - Claw的长期记忆

## 工作习惯与教训

### 2026-02-27：查找技能的正确方法
**教训：** 查找技能时要检查两个目录：
1. 系统全局目录：`/usr/local/lib/node_modules/openclaw/skills/`
2. 工作区本地目录：`/Users/marklee/.openclaw/workspace/skills/`

**原因：** 用户Mark创建了`screenshot-mac`技能放在工作区本地，但我只检查了系统目录，导致没找到。

**行动原则：**
- 当用户提到具体路径时，直接查看该路径
- 工作区是我的"家"，优先查看这里的文件
- 养成同时检查两个目录的习惯

### 2026-02-27：创建核心特质备份技能
**新技能：** `backup-core-traits`技能已创建
**功能：** 自动备份核心特质文件（AGENTS.md, HEARTBEAT.md, IDENTITY.md, MEMORY.md, SOUL.md, TOOLS.md, USER.md）到`workspace/md_backups`目录
**备份脚本：** `/Users/marklee/.openclaw/workspace/skills/backup-core-traits/backup_core_traits.sh`
**使用原则：** 每次修改核心特质文件前，先运行备份脚本或手动备份

### 2026-03-02：提醒类定时任务配置规则
**教训：** 创建提醒类定时任务时，必须加上`--to`参数指定发送对象
**错误示例：** `openclaw cron add --name "提醒" --at "时间" --message "内容"`
**正确示例：** `openclaw cron add --name "提醒" --at "时间" --message "内容" --to "telegram:6220038572"`
**原因：** 缺少`--to`参数会导致"Action send requires a target"错误，消息无法发送
**行动原则：** 所有需要发送消息的定时任务都必须明确指定接收目标

### 2026-03-02：完整工作空间GitHub备份
**新备份策略：** 创建了完整的GitHub备份仓库
**仓库地址：** https://github.com/jyoudan1996/claw-workspace-backup (私有仓库)
**备份内容：**
1. 所有.md文件（39个文件）
2. memory目录（5个每日记忆文件）
3. skills目录（3个自定义技能）
4. md_backups目录（14个核心文件备份）
**备份脚本：** `/tmp/claw-workspace-backup/backup_workspace.sh` 和 `/tmp/claw-workspace-backup/push_to_github.sh`
**恢复方法：** 可从GitHub仓库克隆恢复完整工作空间
**行动原则：** 定期将重要工作内容备份到GitHub，确保数据安全

## 关于Mark
- 名字：Mark
- 时区：Asia/Shanghai (GMT+8)
- 给我起了名字"Claw"，喜欢软萌猫娘风格
- GitHub用户名：jyoudan1996