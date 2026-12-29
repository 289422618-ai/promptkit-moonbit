# 更新记录

## 0.6.1 — 2026-12-30

Web UI 吸顶栏遮挡修复。

- 手机端筛选栏不再吸顶（栏太高会压住下方内容），正常滚动，
  不再遮住「找到 N 条 / 只看有封面 / 导入我的库」一行。
- 风格预设区移到提示词卡片下方，一打开先看到提示词。
- 风格卡参数行加标签「MJ风格参数（复制后粘到提示词末尾）」。

## 0.6.0 — 2026-12-30

10 种风格预设装进仓库，可选分类也能选风格。

- 新增 `styles.mbt`：`Style` 结构体（配色/占比/材质关键词/参数/
  适用题材）+ `builtin_styles()` 10 种 + `find_style` /
  `recommend_styles` / `style_prompt`；新增 4 个测试，共 23 个。
- 每种风格 3 条原创示例提示词共 30 条（`ST01-01`…`ST10-03`），
  存 `examples/styles-library.txt`，`moon run cmd/styles` 解析校验
  validate 0 问题。
- Web UI：筛选区加风格行（10 种 chips 带条数），与分类/标签/搜索
  叠加过滤；风格预设卡片区（色比条+参数一键复制），点卡片即按
  该风格筛选；205 条按题材映射风格，30 条原创示例一并可筛。

## 0.5.1 — 2026-12-30

Web UI 换成提示词小屋同款界面。

- `examples/web/index.html` 改用小屋版布局与配色：浅粉底 `#fff7fb`、
  粉 `#ff6fae`→薰衣草 `#8b7cf6` 渐变、hero logo、粘性搜索栏、
  双列卡片（移动端单列）；强制浅色，手机深色模式下也不发暗。
- 数据与功能不变：内置 205 条、187 张封面（`covers-*.js` 分文件）、
  8 条复用、10 条待定占位；搜索（多词 AND）、分类/标签筛选、
  只看有封面、收藏、随机一条、展开、复制、导入/恢复内置库保留；
  首屏封面 eager 加载，副标题改为内置 205 条。

## 0.5.0 — 2026-12-29

提示词小屋装进仓库：UI 内置作者本人全量提示词与封面图。

- Web UI 内置 205 条作者本人视频提示词（原仓库
  apimodels/muse-video-prompts，同为作者账号），数据结构同
  `export_json`；72 条原创示例库保留在 `examples/library.txt`。
- 新增 `examples/web/covers-*.js`：本项目生成的 187 张封面缩略图
  （宽 480px、base64 内嵌，离线打开即显示），8 条同系列复用代表图，
  10 条封面待定显示占位并标注，不用假图冒充。
- UI 保留搜索（多词 AND）、分类筛选、只看有封面、收藏、详情展开、
  一键复制与导入自己的库；配色沿用动漫版粉紫渐变。

本项目遵循语义化版本（主版本.次版本.修订号）。

## 0.4.0 — 2026-12-29

原创示例库与 UI 升级：仓库自带一套能直接用的提示词库，打开即有效果。

- 新增 `examples/library.txt`：72 条原创提示词、12 个分类（日常陪伴、
  自拍日常、古风场景、城市漫游、自然风光、美食探店、萌宠日常、
  运动活力、职场日常、旅行打卡、节日氛围、科幻幻想），37 条带
  `{{变量}}`、60 条带封面引用；条目场景、人物、台词与文字均为
  本仓库作者自写，不含任何第三方提示词或图片。
- 新增 `cmd/library`：用 PromptKit 本身解析校验该库（stats / validate /
  筛选 / 多词搜索 / Markdown round-trip），`validate` 0 问题。
- Web UI 升级：内置 72 条原创数据（同 `export_json` 结构），新增详情
  展开、导入自己的 `.txt` / `.json` 提示词库（本地解析、不上传）与
  恢复内置库；占位封面按分类配色，换真封面只改 `cover` 路径。

## 0.3.0 — 2026-12-29

封面支持：提示词库条目可以带封面图引用，按封面浏览、查哪些还没封面。

- `Entry` 新增 `cover` 字段（封面图路径或 URL，空字符串表示无封面；
  库只存引用、不存图片字节）。解析支持元数据行 `cover:` / `封面:` /
  `封面：`，与 `tags` / `category` 同级；旧格式无封面行照常解析。
- `export_markdown` 有封面时写回 `cover:` 行（round-trip 不丢）；
  `export_json` 输出 `cover` 字段。
- `stats` 新增 `with_cover` 计数；新增 `filter_with_cover` /
  `filter_without_cover`，后者即待补封面清单。
- `validate` 不把无封面报成问题（封面可选）。
- 新增 `cover_test.mbt`（4 个测试），黑盒测试由 15 个增至 19 个；
  示例与样例库带上封面行，演示待补清单。
- 新增 Web 演示 UI `examples/web/index.html`（单文件、零依赖）：
  动漫风卡片墙，搜索/分类/只看有封面/收藏/一键复制，封面位用
  `cover` 字段；数据结构与 `export_json` 输出一致。

## 0.2.0 — 2026-12-29

初审通过后的第一轮迭代，对照优秀开源项目的文档与结构补强：

- 新增分析模块 `analytics.mbt`：
  - `search_all` 多词 AND 搜索
  - `tag_counts` / `category_counts` 标签与分类频次表
  - `variable_names` 全库变量索引
  - `entries_with_variables` / `entries_without_variables` 条目二分
- 新增 `analytics_test.mbt`，黑盒测试由 11 个增至 15 个。
- README 重构：目录、与文档/表格管理的需求对照表、架构设计、
  已知边界、路线图、许可证章节。
- 新增 `CHANGELOG.md` 与 `CONTRIBUTING.md`。
- `moon.mod` 补齐仓库地址，版本升至 0.2.0。

## 0.1.0 — 2026-12-26

- 首个参赛版本：`parse_library` 解析（中英文元数据键、CRLF、
  自动编号）、`search` / 标签与分类筛选、`{{变量}}` 提取与填充
  （缺失报告）、`dedupe` / `duplicate_ids` / `validate` / `stats`、
  字典序排序、Markdown round-trip 导出与 JSON 导出。
- 可运行示例 `cmd/main`、样例库 `examples/sample.txt`、11 个黑盒测试。
- MIT 许可证。
