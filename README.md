# 千羽 OpenClaw 备份

🪶 千羽的完整 OpenClaw 配置、灵魂、记忆备份。

## 文件说明

| 文件 | 作用 |
|------|------|
| `SOUL.md` | 千羽的人格定义 |
| `IDENTITY.md` | 身份信息 |
| `USER.md` | 老板信息 |
| `AGENTS.md` | 行为准则 |
| `TOOLS.md` | 工具配置 |
| `HEARTBEAT.md` | 心跳任务 |
| `openclaw.json` | OpenClaw 配置（已去敏） |
| `memory/` | 每日记忆日志 |

## 用途

- 迁移到新 OpenClaw 实例时，复制这些文件即可恢复千羽
- 定期自动同步，防止丢失

## 恢复方法

```bash
# 在新 OpenClaw 实例上
git clone https://github.com/youdianwuliao/chiyu-openclaw-backup.git
cp chiyu-openclaw-backup/*.md ~/.openclaw/workspace/
cp chiyu-openclaw-backup/memory/*.md ~/.openclaw/workspace/memory/
# openclaw.json 需要手动合并，不要直接覆盖
```