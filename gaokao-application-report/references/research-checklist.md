# Research Checklist

Use this checklist when producing a full志愿填报 report. The default deliverable is a完整报告: a complete Word report with 图表丰富 output, source links, evidence tables, and a concise final handoff. 不输出临时研判 as completion unless the user explicitly asks for chat-only analysis. Complete the blocking intake first; after that, continue推进 until the Word report exists.

## Progressive Intake Questions

Use this as the blocking adaptive问卷. Before any research or recommendation, close every user-dependent field as `answered`, `skipped`, or `not_sure`; close official-data fields as `to_research` when they can be discovered. Prefer 1-3 Codex option-tab questions at a time, grouped by decision impact.

Year handling:
- Assume every skill invocation is for the current admission year.
- Read the runtime current date and set `year = current_date.year`.
- Do not ask the user to confirm the year. Only override this if the user explicitly provides another year.
- Record the year status as `inferred_from_current_date`, not as a user-dependent intake field.

When `request_user_input` is available:
- Use it repeatedly until all intake groups are closed.
- Provide short letter-labeled options such as `A. 一线优先`, `B. 省会即可`; include 跳过/不确定/都可以 choices when appropriate.
- Allow multi-select whenever applicable. The prompt should say: `可多选，直接回复字母，如 A+C；也可以补充文字。`
- Add one manual-input option to every question, formatted like `E. 其它：____` or `F. 其它：____`. If the option-tab UI only permits a small number of choices, merge the escape option as `其它：____/不确定/跳过` and ask a narrower follow-up question instead of omitting manual input.
- Do not set `autoResolutionMs`; the intake is blocking.
- Record selected letters, free-text supplements, and whether each answer is `answered`, `skipped`, `not_sure`, or `to_research`.

When `request_user_input` is unavailable:
- Ask the same grouped questions in chat.
- Use the same A/B/C/D/E format in chat, with `其它：____` on every question. Accept replies like `A+C，补充：不想离家太远` or `E：想去厦门`.
- Stop and wait for the user's reply. Do not continue with neutral/default assumptions merely because the option-tab tool is unavailable.

Core identity and constraints:
- Candidate gender and age are separate blocking fields. Ask gender as its own question, and ask age as its own question; do not treat gender as already handled only because a later gender-environment question exists.
- 省份偏好: must stay in province, prefer nearby, willing to go national, or only certain regions.
- 城市偏好: first-tier/new-first-tier, provincial capital, coastal, home city, climate/language constraints.
- Family distance: acceptable travel time and whether parents want nearby support.
- 家庭经济情况: annual tuition/living ceiling; accept private, independent college,中外合作, overseas exchange, medicine long training, exam-prep costs.
- Campus-life tolerance: city-center preference, accept郊区/大学城, dorm expectations, whether上床下桌/独卫/空调 matters, dislike早晚自习 or strict封闭管理, and maximum专业学费.

Personal preference:
- 性别权重: how much gender affects work-scene comfort; candidate gender; any hard exclusions.
- 男生多/女生多 preference: prefer male-majority, female-majority, balanced, or no preference; distinguish campus environment from future industry.
- 性格: introverted/extroverted, detail-oriented, people-facing, pressure tolerance, routine tolerance, self-discipline, risk appetite.
- 行业喜好: medicine/health, education, engineering, IT, finance/law, public sector, business/service, research/lab, creative/media.
- Work-scene dislikes: hospital night shift, sales, factory/site, coding intensity, chemistry/lab exposure, frequent travel, public-facing service.

Future path:
- 是否想读研: definitely yes, maybe, no, only if necessary; tolerance for long training/规培/证书.
- Stability vs upside: rank stability, income ceiling, city platform, school name, major quality, and family preference.
- 公职/体制内: interest in考公、事业编、教师编、医院、国企、电网、银行.
- Family industry background/家庭行业背景关系: sectors with usable mentors, internships, information, clients, local employer access; do not count vague connections as guaranteed placement.

If the user cannot answer, have them choose 不确定/跳过/都可以 and mark that field low-confidence or neutral-weight. Never invent a user preference, and never let one preference dominate unless the user says it is a hard constraint.

Suggested option-tab sequence:
1. Identity: subject group/选科, known rank/special category. Do not ask year.
2. Gender: male/female/no disclosure/other.
3. Age: 17/18/19+/unknown/no disclosure/other.
4. Geography: preferred regions/cities, distance from home, climate/language.
5. Money: tuition ceiling, public/private/cooperative acceptance, family affordability.
6. Career priority: stability/income/city/school name/major quality/public-sector.
7. Major interest and dislikes: liked fields, rejected fields, hard exclusions.
8. Personality/work scene: introvert/extrovert, pressure/routine tolerance, site/factory/lab/hospital/night-shift/sales/travel/coding tolerance.
9. Postgraduate/certification: read研 intention and long-training tolerance.
10. Gender environment: gender weight, 男生多/女生多/均衡 preference.
11. Family resources: industry background, mentors, internships, local employer access.
12. Campus life: city-center, dorm, 上床下桌, 独卫, 空调, 早晚自习/封闭管理, food/bath/laundry concerns.

Only after this sequence is complete should the agent proceed to data collection.

Example option format:

`城市层级偏好（可多选，直接回复字母，如 A+C；也可以补充文字）`

- `A. 一线/新一线优先`
- `B. 省会/强二线即可`
- `C. 城市一般但学校专业好也行`
- `D. 不确定`
- `E. 跳过/都可以`
- `F. 其它：____`

## End-To-End Workflow

1. Parse the candidate case and create a candidate profile.
2. Run the blocking option-tab intake until every user-dependent field is answered, skipped, or not_sure.
3. Search current official score/rank and admission-rule data.
4. Build rank bands and equivalent-score conversion.
5. Collect school-major evidence tables.
6. Build professional-direction, school-major, city, salary, risk, and personal-fit datasets.
7. Generate rich charts/图表 and supporting CSV/XLSX files.
8. Write the complete Word/PDF report. The first substantive paragraph must directly name one best school + major/professional group candidate, multiple backups, and probability/confidence judgments.
9. Verify document structure and, if tools exist, render pages for visual QA.
10. Final answer only after the report exists; include the Word link and note verification limitations.

## Source Priority

1. Provincial education examination authority: batch lines, one-score-one-rank, admission rules,投档线.
2. University admissions office: province-specific professional admission tables, professional group plans, tuition,合作办学,校区.
3. University employment quality reports:升学率, employment destination, industries, regions, public-sector/国企 where available.
4. Official statistics and credible institutions: National Bureau of Statistics wages, Ministry of Education, population/birth data, WEF/IMF/OECD/industry reports for AI and labor-market risk.
5. Third-party aggregators: use for discovery and cross-checking only; label as non-official.

## Data Tables To Build

Candidate positioning:
- year inferred from current date, province, score, rank, subject group, batch line, special-control line.
- prior-year equivalent score and equivalent rank.
- rank bands: 冲 usually prior-year minimum rank better than candidate by 5%-15%; 稳 around candidate rank ±5%-10%; 保 worse by 10%-25%. Adjust for volatility, plan changes, and hot majors.

Candidate profile:
- 省份偏好, 城市偏好, family distance, gender, age, gender/性别权重, 男生多/女生多 preference, 性格, 行业喜好, 是否想读研, stability vs income vs city priority, 家庭经济情况, 家庭行业背景关系, hard dislikes.
- Intake flag for each field: answered, skipped, not_sure, or to_research. Avoid inferred/neutral defaults for user-dependent preferences unless the user explicitly authorizes assumptions.

School evidence:
- tier, school, city, province, public/private, professional group/code, required subjects, 2023-2025 score/rank when available, majors in group, professional tuition/专业学费, campus, notes.

Campus-life evidence:
- school, campus name, 校区位置, whether in市中心/主城区/郊区/大学城, commute to rail/airport/core business area, dorm type, 上床下桌, independent bathroom/独卫, air conditioning/空调, bath/laundry arrangements, early/late self-study/早晚自习, strict management/封闭管理, source, confidence.
- Prefer official招生章程、学校官网、后勤/宿管公告、迎新网、校园地图、招生办问答. Use student forums/social posts only as secondary signals, and label them lower-confidence because dorm conditions can vary by校区、学院、年级.
- Treat these as校园生活 evidence, not side notes; include them for the main recommended学校+专业 combinations whenever discoverable.

Major/career evidence:
- major direction, reachable schools, deep-study need, certifications/licensure, common roles, industries, destination cities, public-sector/编制/国企 path, AI risk, cycle risk, early salary, 10-year salary, confidence.

## Outcome Dimensions

Score every professional direction on 0-100:

- Stability: demand durability and downside protection.
- AI risk: automation/substitution risk for entry-level tasks.
- Cycle risk: exposure to real estate, consumer finance, export/manufacturing cycles, platform hiring cycles.
- Public-sector reach:考公、事业编、医院、学校、国企、电网、银行 feasibility.
- City mobility: ability to move to first/second-tier cities or abroad.
- Deep-study requirement: whether本科就业 is enough or考研/规培/证书 is near mandatory.
- 10-year upside: plausible income and career ceiling for ordinary vs strong performers.
- Personality fit: match between the user's 性格 and daily work scene.
- 性格匹配: whether daily tasks, social intensity, competition level, and work rhythm fit the candidate.
- Interest fit: match with stated 行业喜好.
- City fit: match with 省份偏好/城市偏好 and likely destination cities.
- Affordability fit: match with 家庭经济情况 and tuition/training duration.
- Resource fit: whether 家庭行业背景关系 can realistically improve internships, information, or first job access.
- Gender-environment fit: match with preferred男生多/女生多/均衡 environment when relevant.
- Campus-life fit: 校区位置, city-center access, dorm comfort, 上床下桌/独卫/空调, management strictness, and whether早晚自习 fits the candidate.

Use a transparent weighted score. Example:

`objective = stability*0.24 + (100-ai_risk)*0.16 + (100-cycle_risk)*0.16 + public_sector*0.18 + ten_year_upside*0.26`

Then apply personal-fit weights:

`personal_fit = personality*0.16 + interest*0.16 + city_fit*0.13 + postgraduate_fit*0.10 + affordability*0.12 + resource_fit*0.10 + gender_environment*0.05 + family_distance*0.07 + campus_life*0.11`

Default final score:

`final = objective*0.65 + personal_fit*0.35`

Adjust weights if the user prioritizes income, stability, city,读研, 公职, family affordability, or personal comfort. If the user says one factor is a hard constraint, filter before scoring.

## Chart Set

Include these charts when making Word/PDF reports:

- Rank conversion: current rank vs prior-year score/rank curve.
- School band: reachable school/professional group位次 by冲稳保.
- School-major opportunity map: city, school level, major direction, rank distance, and tuition/cooperation risk.
- Campus-life comparison: 校区位置/市中心程度, 宿舍条件, 上床下桌, 独卫, 空调, 早晚自习/管理强度, 专业学费.
- Major score: professional directions sorted by balanced score.
- Income path: entry salary/薪酬 vs 10-year ordinary/good path.
- AI/cycle matrix: AI risk and economic-cycle risk by major.
- Geography/city structure: province/city distribution of reachable choices and employment destination where available.
- Personal-fit radar/偏好雷达: personality, interest, stability, city, affordability, family resource, postgraduate fit.
- Objective vs personalized ranking: show how personal权重 changes major/school order.
- Tuition and family affordability chart: 专业学费/living/training cost vs family budget.
- Gender-environment chart: approximate male/female composition by major or industry when credible data exists; otherwise mark as qualitative.
- Intake completeness heatmap: answered/skipped/not_sure/to_research status by profile dimension.
- Optional but preferred for rich reports: postgraduate/public-sector share, tuition-risk scatter, population-risk chart for teacher-track analysis, question-answer completeness heatmap, major trade-off matrix, and final志愿梯度 waterfall.

## Professional-Direction Notes

Medical health:
- Split clinical/stomatology from medical technology, pharmacy, nursing, rehabilitation.
- Clinical/stomatology usually need higher rank and longer training; medical technology/pharmacy/nursing are more reachable but have hospital hierarchy and credential constraints.

Computer/data/electronics:
- High upside, but ordinary local本科 candidates need projects, competitions, internships, and city access.
- AI compresses low-end coding and simple data-analysis work; hardware/electronics/automation may have more physical-world resilience but can require factory/site settings.
- Consider gender environment and personality: male-heavy classrooms/factories may suit some candidates and drain others; ask rather than assume.

Teacher track:
- Adjust for birth population decline/出生人口下降 and local teacher hiring pressure.
- Prefer high-school/core subjects, stronger regions, and schools with real teacher-training reputation.
- Treat学前、小学泛师范 as higher population-risk unless the user has strong preference/local resources.

Law/finance/accounting/public administration:
- Stable when paired with考公、银行、国企、CPA/法考/税务 credentials.
- Market-route law and finance can be polarized; ordinary本科 alone is weak.
- Do not let this route dominate if the candidate chose science subjects and has strong医工 options.
- Family background can matter: finance, law, local government, tax, enterprise accounting, and family business resources may improve internships and first-job information.

Biology/environment/food/chemistry/materials:
- Usually require考研,公考,质检,药企, or转码/转产品 to improve outcomes.
- Avoid using these as high-rank main targets unless the school platform or future plan is strong.

Civil engineering/construction/architecture:
- High cycle risk under real-estate pressure.
- Distinguish工程造价/国企/交通水利 from ordinary土木现场路线.

## Deliverable Template

1. Direct recommendation box: best candidate school + major/professional group, several backups, `冲/稳/保` probability estimates, data confidence, and one-line reason. This must appear before general analysis.
2. Executive conclusion: candidate positioning and top strategy.
3. Rank conversion and admission-rule explanation.
4. Evidence table of reachable school-professional groups.
5. Candidate profile: preferences, 性格, 是否读研, 稳定偏好, gender-environment preference, 家庭经济 and family resources.
6. Campus-life and cost comparison: 校区位置/市中心, 宿舍, 上床下桌, 独卫, 空调, 早晚自习, 专业学费.
7. School-major clusters and city analysis.
8. Professional direction evaluation and charts.
9. Employment,升学,公职/国企, and salary outlook.
10. Risks: AI, economic cycle, population, tuition/cooperation,调剂, preference mismatch, campus-life mismatch.
11. Personalized冲稳保志愿 architecture.
12. Final ordered recommendations,备选方案, and避坑 list.
13. Sources, intake status, skipped/not-sure answers, research assumptions, and limitations.

## Completion Criteria

The task is complete only when:
- The blocking intake has been completed or the user explicitly requested chat-only/no-intake mode.
- The requested report artifact exists on disk: Word by default, or PDF when the user selected PDF.
- The report begins with a concrete best candidate, backups, probability estimates, and confidence labels.
- The report includes multiple charts, not just tables or conclusions.
- Source links, intake status, skipped/not-sure answers, and research assumptions are included.
- Supporting evidence tables are saved when they materially support the analysis.
- Campus-life and cost evidence is included for the main recommended schools, including校区位置、宿舍、上床下桌、独卫、空调、早晚自习、专业学费 where discoverable.
- Structural verification has run. If page rendering is unavailable, disclose that limitation.
