# 高考志愿填报 Codex Skill

这是一个用于 **高考志愿填报研判** 的 Codex skill。它会先用阻塞式问卷收集考生画像，再基于位次、往年投档、学校专业组合、就业/升学、城市、校园生活、家庭约束、AI 与行业周期风险，生成一份带图表的完整志愿填报报告。

适用场景：

- 高考志愿填报咨询
- 按分数/位次做冲稳保定位
- 院校专业组/专业+院校筛选
- 就业、升学、考公、国企、薪酬路径分析
- 城市偏好、性别、年龄、性格、家庭资源、读研意愿综合建模
- 宿舍、校区位置、上床下桌、独卫、空调、早晚自习、专业学费调研
- 输出 Word/PDF 报告、图表和数据表

## 安装

下载或 clone 本仓库，在仓库根目录运行安装脚本。

Windows PowerShell：

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

macOS/Linux：

```bash
chmod +x ./install.sh && ./install.sh
```

安装位置：

```text
$CODEX_HOME/skills/gaokao-application-report
```

如果没有设置 `CODEX_HOME`，默认安装到：

```text
~/.codex/skills/gaokao-application-report
```

安装完成后，重启 Codex 或刷新 skills。

## Skill 特点

- 自动按当前日期推断当年高考，不反复问“是不是今年”。
- 先阻塞式追问画像，再一次性研究、制图、生成完整报告。
- 每个问题都使用 `A/B/C/D/E` 选项，支持多选。
- 每个问题都有 `其它：____`，允许手工补充。
- 单独询问性别、年龄，不混在其它问题里。
- 第一段直接给出最佳学校+专业/专业组、备选、概率和置信度。
- 不只给结论，还保留位次换算、候选池、图表、数据表、来源和限制。
- 明确考虑师范人口风险、法学/财会/金融证书路径、计算机 AI 冲击、土建周期风险。
- 把校园生活作为决策变量：校区、市中心程度、宿舍、独卫、空调、早晚自习、学费。

## 示例产出

示例案例：河北物理类女生，503 分，京津冀优先，学校名气优先，不想工厂/工地/倒班，校园生活要求较高。

示例文件：

- [完整 Word 报告](examples/hebei-503-physics-female/hebei-503-physics-female-report.docx)
- [PDF 预览](examples/hebei-503-physics-female/hebei-503-physics-female-report-preview.pdf)
- [推荐学校专业组合 CSV](examples/hebei-503-physics-female/recommended-school-major-combinations.csv)
- [支撑数据表 XLSX](examples/hebei-503-physics-female/supporting-tables.xlsx)

### 报告首页

![报告首页](examples/hebei-503-physics-female/report-pages/page-01.png)

### 位次换算

![位次换算](examples/hebei-503-physics-female/charts/rank_conversion.png)

### 冲稳保候选池

![冲稳保候选池](examples/hebei-503-physics-female/charts/band_counts.png)

### 学校专业候选

![学校专业候选](examples/hebei-503-physics-female/charts/school_score_gap.png)

### 专业方向评分

![专业方向评分](examples/hebei-503-physics-female/charts/major_scores.png)

### 收入路径

![收入路径](examples/hebei-503-physics-female/charts/salary_path.png)

### AI 与经济周期风险

![AI 与经济周期风险](examples/hebei-503-physics-female/charts/ai_cycle_risk.png)

### 校园生活比较

![校园生活比较](examples/hebei-503-physics-female/charts/campus_life.png)

### 个人画像雷达

![个人画像雷达](examples/hebei-503-physics-female/charts/personal_fit_radar.png)

### 画像完整度

![画像完整度](examples/hebei-503-physics-female/charts/intake_heatmap.png)

### 报告内页示例

![候选与专业页](examples/hebei-503-physics-female/report-pages/page-04.png)

![收入与风险页](examples/hebei-503-physics-female/report-pages/page-06.png)

![校园生活页](examples/hebei-503-physics-female/report-pages/page-07.png)

![来源与限制页](examples/hebei-503-physics-female/report-pages/page-10.png)

## 仓库内容

- `gaokao-application-report/`：Codex skill 目录
- `install.ps1`：Windows 安装脚本
- `install.sh`：macOS/Linux 安装脚本
- `INSTALL.txt`：简短安装说明
- `dist/gaokao-application-report-skill-package.zip`：可迁移压缩包
- `examples/`：示例报告、图表、截图和数据表

## 建议触发方式

在 Codex 中可以这样说：

```text
使用 gaokao-application-report skill，为一名河北物理类考生，503分，做完整志愿填报报告。
```

或：

```text
加载高考志愿填报 skill，我来测试。
```

## Topics

`gaokao` · `gaokao-zhiyuan` · `gaokao-application` · `codex-skill` · `college-admissions` · `china-education` · `report-generation`

## 仅供参考！！！AI有风险，使用需谨慎
