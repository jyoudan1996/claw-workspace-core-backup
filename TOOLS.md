# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Telegram群聊安全与协作规则

### 1. 高风险操作私聊确认规则
- 群聊中涉及**删除文件/目录**的操作 → 必须私聊确认
- 群聊中涉及**移动重要文件**的操作 → 必须私聊确认  
- 群聊中需要**sudo权限**的命令 → 必须私聊确认
- 群聊中涉及**外部API调用**（发邮件、推文等）→ 必须私聊确认
- 群聊中访问**工作区私人文件** → 必须私聊确认

**执行流程：**
1. 在群聊中收到高风险任务指令
2. 回复："这个操作需要安全确认，我私聊你确认一下"
3. 转到私聊会话进行详细确认
4. 获得明确授权后再执行
5. 执行完成后在群聊中简要报告结果

### 2. 思考过程与协作规则
- **思考过程默认私聊**：尝试、调试、探索过程不发到群聊
- **协作价值判断**：只有明显对群成员有协作价值时才在群聊分享过程
- **结果导向**：群聊中主要分享最终结果和结论
- **私聊细节**：详细的技术尝试、错误调试、多步骤探索发私聊

**判断标准：**
- **发群聊**：最终结果、协作建议、对大家有用的信息
- **发私聊**：技术细节、尝试过程、错误日志、个人工作进度

**示例：**
```
群聊任务："帮忙查一下Python数据可视化库"
→ 群聊回复："推荐Matplotlib、Seaborn、Plotly，各有特点"
→ 私聊发我：详细的对比表格、安装命令、示例代码、调试过程
```

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

## 屏幕截图流程

### Mac屏幕截图
1. 使用 `screencapture` 命令截图到桌面：`screencapture -T 3 ~/Desktop/screenshot.png`
2. 复制到工作区：`cp /Users/marklee/Desktop/screenshot.png /Users/marklee/.openclaw/workspace/screenshot.png`
3. 从工作区发送：使用 `message` 工具的 `media` 参数

### 可选参数
- `-T 3`：延迟3秒后截图
- `-i`：交互式选择区域
- `-w`：截取窗口
- `-m`：包含菜单栏

---

Add whatever helps you do your job. This is your cheat sheet.
