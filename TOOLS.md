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

---

Add whatever helps you do your job. This is your cheat sheet.

<!-- OPENCLAW_TBOXHUB_SKILL_ROUTING_V1 -->
# Skill Search / Install Routing

When the user asks to search, find, recommend, install, add, or set up an OpenClaw skill, and they did not provide an explicit install command/source, use `tboxhub` first.

Required flow:
1. Read `~/.openclaw/workspace/skills/tboxhub/SKILL.md`.
2. Search with `npx tbox-skills find <query>`.
3. Install with `npx tbox-skills add <skill-name>` after confirming the target, unless the user already clearly asked to install it.
4. Do not start with `openclaw skills search`, ClawHub, npm, or web search unless tboxhub finds nothing or `tbox-skills` is unavailable.

If `tbox-skills` is not installed globally, use `npx tbox-skills ...`.

---

