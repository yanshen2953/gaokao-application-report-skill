---
name: gaokao-application-report
description: Use when researching Chinese 高考志愿填报, score/rank/位次 positioning, 院校专业组 choices, 冲稳保 strategy, employment/升学 outcomes, city preference/城市偏好, campus life/宿舍/校区位置, gender/性别权重, personality/性格, industry preference/行业喜好, postgraduate intent/读研, family economics/resources, AI/cycle risk, or producing a complete sourced Word report with rich charts/图表.
---

# Gaokao Application Report

## Overview

Produce a data-backed志愿填报研判 for a specific Chinese高考 candidate. Treat rank, subject group, province rules, personal preference, family resources, major fit, career outcomes, and downside risk as one decision system. Default to a two-phase deliverable: first complete a blocking option-tab intake, then research, chart, and produce the final Word report in one pass.

## Operating Contract

- 分两段完成: (1) 阻塞式画像问卷; (2) 一次性研究、制图、写 Word。Do not research, rank schools, or generate the report until the intake gate is complete.
- Intake gate is complete only when every user-dependent field is marked `answered`, `skipped`, or `not_sure`; fields discoverable from official data may be marked `to_research`. Never silently fill personal preferences with defaults before the intake gate.
- Use Codex's option-tab mechanism for intake when available: call `request_user_input` repeatedly, 1-3 questions per call, no `autoResolutionMs`, and include choices that let the user say 跳过/不确定/都可以. Continue asking the next option tab until the intake checklist is closed.
- If `request_user_input` is unavailable, ask the same grouped questions in chat and stop for the user's reply. Do not proceed with assumptions merely because the tool is unavailable.
- After the intake gate, do not pause again for optional details. Missing items explicitly skipped or answered as 不确定 should be carried into the report as low-confidence or neutral-weight variables.
- 一次性做到最终产出 after intake: do not stop after a preliminary chat answer, temporary ranking, or “初步判断”. Continue through research, evidence tables, rich charts, and the complete Word report.
- 不输出临时研判 as the final response: final response only after the Word report exists, unless the user explicitly asks for chat-only analysis.
- Do not output a final recommendation in chat before the Word report exists. Commentary updates may say what is being researched, but avoid replacing the deliverable with a short answer.
- Final report must start decisively: the first substantive paragraph must name one best candidate school + major/professional group, several backup candidates, and probability/confidence judgments such as `冲刺录取概率`, `稳妥概率`, `保底概率`, and `data confidence`. Do not open with vague principles or only say “需要综合考虑”.
- If the user explicitly asks only for a chat answer, spreadsheet, or quick screening, follow that requested scope; otherwise complete报告 is the default.

## Required Inputs

Complete this intake before analysis. Ask through option tabs first; allow the user to skip or choose fuzzy options. Do not use silent defaults for user-dependent preferences. Treat the admission year as the current year from the runtime date; do not ask the user for year unless they explicitly say the case is not a current-year考生.

Question format rules:

- Every intake question must present choices labeled `A.`, `B.`, `C.`, `D.`, `E.` or similar short letter labels.
- Allow multi-select whenever more than one preference can be true. Say explicitly: `可多选，直接回复字母，如 A+C；也可以补充文字。`
- Always include at least one fuzzy/escape option such as `D. 不确定`, `E. 跳过/都可以`, where appropriate.
- Every intake question must include a manual supplement choice labeled like `E. 其它：____` or `F. 其它：____`, so the user can type a custom answer without fighting the option set.
- If the option-tab UI limits the number of choices, reserve one option for `其它：____/不确定/跳过` and split dense intake areas into more questions rather than dropping the manual-input option.
- If `request_user_input` is available, put the letter in each option label, for example `A. 一线优先`. If using chat fallback, ask grouped questions in the same lettered format.
- Record both selected letters and free-text supplements in the candidate profile. Treat free text as higher priority when it conflicts with a generic option.

- Candidate province, score, rank/位次, subject group/选科, gender, age, batch/special category if any. Admission year is `current_date.year` by default and should be recorded as `inferred_from_current_date`.
- Preferences and constraints: 省份偏好, 城市偏好, public vs private, tuition ceiling, family distance, medical/teacher/public-sector interest, willingness to考研/读研/考公, unacceptable majors.
- Personal fit: 性别权重, 性格, 行业喜好, stability/income/upside priority, preferred workplace gender mix such as男生多/女生多/均衡, communication tolerance, pressure tolerance, night-shift/site/factory/sales tolerance.
- Family context: 家庭经济情况, affordability for private/cooperative/overseas paths, 家庭行业背景关系, usable internships/mentors/local resources, home-city employment preference.
- Campus-life constraints: 校区位置, 是否在市中心/郊区/大学城, commute convenience, 宿舍条件, 是否上床下桌, 独卫, 空调, 早晚自习/封闭管理, 食堂/洗浴/校园安全, and each major's 专业学费.
- Output format: chat summary, spreadsheet, Word report, or charts.

Minimum blocking option-tab groups:

1. **Candidate identity**: province, score, rank if known, subject group/选科, batch/special category if any. Do not ask for year; infer it from current date unless the user gives a different year.
2. **Gender**: ask candidate gender as its own blocking question, with options for male, female, no disclosure/不方便说, and `其它：____`.
3. **Age**: ask candidate age as its own blocking question, with common current-year senior-high ranges such as 17, 18, 19+, 不确定/不方便说, and `其它：____`.
4. **Geography**: province/city preference, first/second-tier preference, distance from home, climate/language constraints.
5. **Money and school type**: tuition ceiling, public/private/independent college/cooperative program acceptance, study-abroad or exchange affordability.
6. **Career priority**: stability vs income vs city platform vs school name vs major strength; public-sector/teacher/medical/state-owned-enterprise interest.
7. **Major and industry preference**: liked fields, disliked fields, hard exclusions, industry curiosity.
8. **Personality and work scene**: introversion/extroversion, pressure tolerance, routine tolerance, site/factory/lab/hospital/night-shift/sales/travel/coding tolerance.
9. **Postgraduate plan**: definitely读研, maybe, no, only if necessary, tolerance for long training/certificates.
10. **Gender environment**: how much gender affects comfort, prefer男生多/女生多/均衡/无所谓.
11. **Family context**: family economy, family industry background/resources, usable mentors/internships/local employers, home-city employment plan.
12. **Campus life**: city-center vs郊区/大学城, dorm requirements, 上床下桌, 独卫, 空调, 早晚自习/封闭管理 tolerance, food/bath/laundry concerns.
13. **Deliverable options**: Word report by default; optional spreadsheet/PDF/slides if requested.

If rank is absent, mark it `to_research`, search official/credible一分一段 tables, and estimate rank from score after intake. If current-year tables or admission data may have changed, browse and cite sources.

## Research Workflow

1. **Blocking option-tab intake before any recommendation.** Build a candidate profile from score data plus preferences, 性格, 行业喜好, 读研意愿, 稳定偏好, gender-mix preference, and 家庭经济/行业资源. Use repeated `request_user_input` option tabs when available; otherwise ask the same grouped intake in chat and wait. The user may answer 跳过/不确定/都可以, but every field must be explicitly closed before research begins.
2. **Lock the position by rank, not raw score.** Find current-year批次线 and一分一段. Convert the candidate's rank to prior-year等位分 and define rank bands: 冲, 稳, 保.
3. **Respect local admission mechanics.** Confirm whether the province uses院校专业组, 专业+院校, 文理/历史物理, 平行志愿,提前批,服从调剂,再选科 restrictions, regional专项/定向/面向地市 rules.
4. **Build the evidence table.** Collect prior-year院校/专业组最低分、最低位次、专业明细, using official admissions offices first; use third-party aggregators only when official data is missing, and label them.
5. **Cluster school-major combinations.** Identify repeated reachable combinations rather than isolated names: school + city + group + major direction + rank distance + tuition/合作办学.
6. **Analyze outcomes and lived experience.** For enriched school-major clusters, research employment reports,考研/升学比例, public-sector/编制/国企 routes, common destination cities, likely industries, whether family resources improve access, and campus-life facts such as校区位置、宿舍、独卫、空调、上床下桌、早晚自习、专业学费.
7. **Score professional directions with two layers.** Score objective outlook first; then apply personal-fit weights for city, gender, personality, industry interest,读研, stability, affordability, family background, and campus-life fit.
8. **Generate strategy.** Give a冲稳保志愿 architecture, not a single answer. Separate high-upside choices from stable choices, personality-fit choices, family-resource choices, and hard避坑 directions.
9. **Deliver a complete report with rich charts.** Open with a direct recommendation box: best candidate, backup candidates, probability/confidence, and reason. Then include rank conversion, school band, major score, personal-fit radar, income path, AI/cycle risk, geography/city distribution, and preference trade-off charts. Save the final Word/PDF document and supporting CSV/XLSX/PNG assets.

For the detailed checklist, read `references/research-checklist.md`.

## Judgment Rules

- Use rank as the primary comparison; raw score is secondary.
- Treat preference information as decision weight, not decoration. A “better” major on paper can be worse if it conflicts with personality, city preference, family affordability, or willingness to读研.
- Treat campus-life information as part of decision quality, not gossip. Downtown access, dormitory comfort, management strictness, and专业学费 can change four-year satisfaction and family pressure.
- Do not overvalue school names when the candidate can only enter weak/expensive/unwanted groups.
- Do not assume师范 is always stable; account for birth-rate decline, school-stage, subject strength, and regional编制 pressure.
- Do not assume法学 is universally best; split法学/财会/金融/公管 into考公证书路线 and market-route outcomes.
- Do not treat计算机 as automatically high income; distinguish strong project/internship candidates from low-end coding exposed to AI.
- For物化生 candidates, explicitly evaluate医技、药学、护理、电子信息、自动化、计算机、生物化工、师范 and财会法学 alternatives.
- For女生, discuss work scene and preference honestly: night shifts, hospital hierarchy, engineering site/factory context, code internship intensity, lab/chemical exposure, sales pressure. Do not use gender stereotypes as hard exclusions.
- For gender mix preference, discuss campus/industry composition as comfort and social-environment fit; do not turn男生多/女生多 into a crude quality ranking.
- For family background, distinguish real usable resources from vague家庭关系: internships, mentorship, local employer access, hospital/school/government/enterprise familiarity, and affordability.
- If data is weak, continue searching or mark confidence. Never fabricate exact employment rates, salaries, or destination cities.

## Report Standard

When asked for a complete report:

- Create a Word document unless the user asks otherwise; when the user gives a candidate case without specifying format, treat it as a request for a complete Word report.
- Include source links/来源 and date-sensitive notes.
- Include raw evidence tables as CSV/XLSX when useful.
- Include rich charts/图表 inside the document, not only conclusions.
- The first paragraph/first recommendation box must directly answer: `最佳候选是谁`, `推荐专业/专业组是什么`, `备选有哪些`, `各自录取概率和置信度是多少`, and `为什么`. Avoid vague openings.
- Include the candidate profile, intake answers, skipped/not-sure fields, and how personal权重 changed the final ranking.
- Include a campus-life/校园生活 table covering校区位置/是否市中心、宿舍、上床下桌、独卫、空调、早晚自习/管理强度、专业学费, with source confidence.
- State intake status, explicit skipped/not-sure fields, research assumptions, and confidence levels.
- Verify the document structurally. If page rendering is unavailable, report that limitation.

## Common Mistakes

| Mistake | Correction |
|---|---|
| Using only current score | Convert rank to prior-year等位分 and compare位次 |
| Listing schools without majors | Use school + professional group + major direction |
| Ignoring城市 and升学 | Track city platform,考研/留学/就业 destinations |
| Saying“稳定” without downside | Check人口、AI、经济周期、编制、证书/执业门槛 |
| Only giving final recommendation | Include tables, charts, and evidence trail |
| Skipping the intake gate | Ask blocking option-tab groups first; allow 跳过/不确定, then continue |
| Making users type long answers | Label options A/B/C/D/E, allow multi-select, and allow free-text supplements |
| No suitable option for a personal answer | Add `其它：____` to every question and record the manual text |
| Opening report with vague analysis | Start with best candidate, backups, and probability/confidence judgments |
| Using silent default preferences | Record answered/skipped/not_sure/to_research status for each field |
| Giving a chat-only初判 | Generate the complete Word report before final answer |
| Ignoring生活条件 | Research校区位置、宿舍、独卫、空调、早晚自习、专业学费 |
