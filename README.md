# Slow Boring Chart Skill

A [Claude Code](https://claude.com/claude-code) skill for creating publication-ready charts with the [Slow Boring](https://slowboring.com) aesthetic — clean, minimal design with a teal accent color and logo watermark.

## What's in here

- `SKILL.md` — the skill definition Claude Code reads
- `slowboring_chart_theme.R` — ggplot2 theme, color palette, and `save_slowboring_chart()` helper
- `Slow_Boring_logo.png` — watermark applied to PNG output

## Install

Clone (or download) this repo into your Claude Code skills directory:

```bash
git clone https://github.com/myglesias/slowboring-chart-skill.git ~/.claude/skills/chart
```

That's it. In Claude Code, the skill will be available as `/chart`, and Claude will auto-invoke it when you ask for a chart.

## Usage

Just ask Claude Code for a chart — e.g. "make a line chart of US unemployment since 2000." The skill handles theme setup, colors, and saving PNG (with logo) + PDF (without) versions.

See `SKILL.md` for the full template and available helpers.

## Brand colors

- Teal (primary): `#04B2A5`
- Dark gray: `#505050`
- Medium gray: `#808080`
- Background: `#f5f5f5`
