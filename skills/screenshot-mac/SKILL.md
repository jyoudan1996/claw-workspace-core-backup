---
name: screenshot-mac
description: Capture and send macOS screen screenshots. Use when: (1) User asks to capture current screen, (2) Need to share visual information from macOS desktop, (3) Troubleshooting or demonstrating UI issues. Works on macOS with screencapture command.
---

# macOS Screen Capture Skill

This skill provides a workflow for capturing macOS screen screenshots and sending them to the user.

## Quick Start

When user asks for a screenshot:

1. Use `screencapture` command to capture the screen
2. Copy the screenshot to workspace directory
3. Send via message tool with media attachment

## Detailed Workflow

### 1. Capture Screen

Use the macOS built-in `screencapture` command:

```bash
screencapture -x -t png /tmp/screenshot_$(date +%s).png
```

- `-x`: Do not play the capture sound
- `-t png`: Save as PNG format
- Timestamp in filename prevents conflicts

### 2. Verify Capture

Check if the screenshot was created:

```bash
ls -la /tmp/screenshot_*.png
```

### 3. Copy to Screenshots Directory

Copy the screenshot to screenshots directory for sending:

```bash
cp /tmp/screenshot_*.png /Users/marklee/.openclaw/workspace/screenshots/current_screen.png
```

### 4. Send to User

Use the message tool to send the screenshot:

```javascript
message({
  action: "send",
  message: "截好啦！这是你Mac的当前屏幕截图～🐱",
  media: "/Users/marklee/.openclaw/workspace/screenshots/current_screen.png"
})
```

## Notes

- Screenshots are saved to: `/Users/marklee/.openclaw/workspace/screenshots/`
- The screenshot includes all displays if multiple monitors are connected
- Temporary files in `/tmp/` are automatically cleaned by macOS
- For selective area capture, use `screencapture -i` (interactive mode)
- For window capture, use `screencapture -w` (window mode)

## Troubleshooting

If `screencapture` fails:
- Check if user has screen recording permissions in System Settings > Privacy & Security
- Try running with `sudo` if permission issues (but avoid if possible)
- Alternative: use `nodes` tool if OpenClaw Node is paired with the Mac