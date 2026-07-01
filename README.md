# Gaokao Application Report Skill

This repository packages a Codex skill for Chinese 高考志愿填报 research and report generation.

The skill guides Codex through a blocking candidate intake, rank-based school-major positioning, current-data research, campus-life checks, career and salary analysis, and a chart-rich Word/PDF-style final report.

## Install

Download or clone this repository, then run the installer from the repository root.

Windows PowerShell:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

macOS/Linux:

```bash
chmod +x ./install.sh && ./install.sh
```

The installer copies `gaokao-application-report` into:

```text
$CODEX_HOME/skills
```

If `CODEX_HOME` is not set, it uses:

```text
~/.codex/skills
```

Restart Codex or refresh skills after installation.

## Package Contents

- `gaokao-application-report/` - the Codex skill directory
- `install.ps1` - Windows installer
- `install.sh` - macOS/Linux installer
- `INSTALL.txt` - short installation notes
- `dist/gaokao-application-report-skill-package.zip` - portable zip package

## Skill Highlights

- Infers the admission year from the current runtime date.
- Uses blocking A/B/C/D option-style intake.
- Includes `其它：____` manual input on every question.
- Asks gender and age as separate required intake fields.
- Requires rank/位次 positioning instead of raw-score-only analysis.
- Produces a complete report with direct first-paragraph recommendations, probability/confidence judgments, rich charts, sources, and campus-life research.
