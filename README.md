# PromptKit — 提示词库文本工具（MoonBit）

> GitHub: https://github.com/289422618-ai/promptkit-moonbit
>
> MoonBit 线上开源黑客松 2026–2027 · 十二月赛参赛项目（报名初审已通过）
>
> 作者：San's · 许可证：MIT · 版本：0.8.3

一个零依赖的 MoonBit 库 + 可运行示例，用来管理纯文本提示词库：
解析、搜索、按标签/分类筛选、提取并填充 `{{变量}}`、去重、校验、
统计、频次分析、封面引用管理，以及导出 Markdown（可回读）/ JSON。

适合把散落在文档里的视频/图片提示词整理成一个可搜索、可复用、
可批量换角色/车型/场景的库——例如 200+ 条提示词的个人库，
一条模板换个变量就能生成新提示词，缺变量时明确报出来，不会静默出错。

## 快速开始

安装 MoonBit 工具链（官方方式）：

```bash
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
export PATH="$HOME/.moon/bin:$PATH"
moon version
```

运行示例、跑测试：

```bash
moon run cmd/main   # 可运行示例：解析→搜索→填充→导出 JSON
moon test           # 27 个黑盒测试
moon run cmd/library # 用库本身校验内置 72 条原创示例库
moon run cmd/styles  # 校验 10 种风格预设与 30 条原创风格示例
moon check          # 类型检查
```

Web 演示 UI：浏览器直接打开 `examples/web/index.html`（见[下文](#web-演示-ui)）。

## 目录

- [为什么不用文档/表格管提示词](#为什么不用文档表格管提示词)
- [快速开始](#快速开始)
- [输入格式](#输入格式)
- [API](#api)
- [示例输出](#示例输出)
- [Web 演示 UI](#web-演示-ui)
- [架构设计](#架构设计)
- [项目结构](#项目结构)
- [已知边界](#已知边界)
- [路线图](#路线图)
- [参与贡献](#参与贡献)
- [许可证](#许可证)

## 为什么不用文档/表格管提示词

| 需求 | 文档/表格 | PromptKit |
|---|---|---|
| 按关键词+标签找一条 | 全文搜索靠运气 | `search` / `search_all`（多词 AND）+ 标签/分类精确筛选 |
| 一条模板换角色/车型复用 | 手工改字，容易漏改 | `{{变量}}` 提取与填充，缺变量明确报告 |
| 库大了查重复、查缺标签 | 人眼逐条看 | `dedupe` / `duplicate_ids` / `validate` 一键清单 |
| 看哪些标签/分类最常用 | 无 | `tag_counts` / `category_counts` 频次表 |
| 整库换一套变量批量生成 | 逐条复制粘贴 | `variable_names` 先列全库变量，填一次渲染整库 |
| 接网页/其他工具 | 导出格式不稳定 | `export_json`；`export_markdown` 可回读（round-trip） |
| 中英文混排元数据 | 格式各写各的 | `tags:`/`标签：`、`category:`/`分类：` 都认 |
| 按封面挑提示词、查哪些还没封面 | 图和词分开存，对不上 | 条目带 `cover:` 封面引用，`filter_without_cover` 一键待补清单 |

边界也很明确：这是一个**文本库处理库**，不是 AI 生成工具——
不调用任何模型 API、不联网、不读文件（见[已知边界](#已知边界)），
边界小、能跑、能测，不堆功能。

## 输入格式

一条条目如下，条目之间用单独一行 `===` 分隔（新 `## ` 标题也会自动
开始新条目，分隔行可省）：

```text
## EX01 | 九秒特写
tags: 人像, 特写, 9s
category: 视频
cover: covers/EX01.webp
---
{{角色}} 正对镜头 9 秒，{{镜头}} 固定不动。
===
## EX02 | 城市夜驾
标签：汽车，夜景、运镜
分类：视频
封面：covers/EX02.webp
---
一辆 {{车型}} 穿过 {{城市}}，湿润路面倒映霓虹。
===
## 无编号草稿
只有正文、没有元数据也可以，会自动编号 P3。
```

规则：

- 标题行 `## 编号 | 标题`，编号可省（自动 `P1`、`P2`…）。
- 元数据键支持 `tags:` / `tag:` / `标签:` / `标签：`、
  `category:` / `分类:` / `分类：` 与 `cover:` / `封面:` / `封面：`；
  标签分隔符支持 `, ， 、 ; ；`。
- `cover` 是封面图的路径或 URL（库只存引用、不存图片），可选；
  没有封面行的旧库照常解析，`cover` 为空字符串。
- `---` 分隔元数据与正文；没有元数据时正文可直接写。
- 第一个标题之前的文字视为前言，忽略。支持 CRLF 换行。
- 完整样例见 [`examples/sample.txt`](examples/sample.txt)。

## API

核心库 `promptkit.mbt`：

| 函数 | 作用 |
|---|---|
| `parse_library(text)` | 解析文本库为 `Array[Entry]` |
| `search(entries, query)` | 大小写不敏感子串搜索（编号/标题/分类/标签/正文） |
| `filter_by_tag` / `filter_by_category` | 精确筛选（大小写不敏感） |
| `filter_with_cover` / `filter_without_cover` | 有封面条目 / 待补封面清单（0.3.0 新增） |
| `find_by_id(entries, id)` | 按编号查找，返回 `Entry?` |
| `normalize_placeholders(body)` / `normalize_library(entries)` | 把自然占位 `【人物】`/`［城市］` 规范化为 `{{人物}}`，之后可提取/填充；已有变量、空括号、未闭合括号不动，重复规范化无副作用 |
| `extract_variables(body)` | 提取 `{{变量}}` 名，去重保序 |
| `fill_template(body, values)` | 填充变量；缺失的保留占位符并在 `missing` 里报告 |
| `dedupe(entries)` | 按正文去重（空正文按标题），保留首条 |
| `duplicate_ids(entries)` | 列出重复编号 |
| `validate(entries)` | 空标题/空正文/无标签/重复编号的问题清单 |
| `stats(entries)` | 条目数、分类数、标签数、正文总长、含变量条数、含封面条数 `with_cover` |
| `sort_by_id` / `sort_by_title` | 字典序排序副本，不改原数组 |
| `export_markdown(entries)` | 导回文本库格式，解析结果与原条目一致（round-trip） |
| `export_json(entries)` / `json_escape(s)` | 导出 JSON 数组 / 转义字符串 |

分析模块 `analytics.mbt`（0.2.0 新增）：

| 函数 | 作用 |
|---|---|
| `search_all(entries, query)` | 多词 AND 搜索，如 `"night 汽车"` 两词都要命中 |
| `tag_counts(entries)` | 标签频次表（`Array[Count]`，多者靠前） |
| `category_counts(entries)` | 分类频次表（无分类不计） |
| `variable_names(entries)` | 全库 `{{变量}}` 名索引，去重排序 |
| `entries_with_variables` / `entries_without_variables` | 模板条目 / 可直接用条目二分 |

注意一个 MoonBit 细节：字符串的 `Compare` 是 shortlex（短的在前），
直接用会把 `P3` 排到 `EX01` 前面；本库排序用 `lexical_compare`
做真正的字典序，代码里有注释说明。

## 示例输出

`moon run cmd/main`（节选）：

```text
PromptKit demo
entries=3 categories=2 tags=8 with_variables=3 with_cover=2 body_chars=270

Search "night":
  [EX02] City night drive (tags: 汽车, 夜景, 运镜)

Variables in EX02: 车型, 城市
Filled: A 示例跑车 crosses 雨后的城市街道 at night, ...
Missing: 0
Without cover yet:
  [EX03] Product hero shot
Validation issues: 0
```

内置原创示例库 [`examples/library.txt`](examples/library.txt)（72 条、
12 分类、37 条带 `{{变量}}`、60 条带封面引用，条目场景与文字均为
本仓库作者自写），用库本身校验：

```bash
$ moon run cmd/library
PromptKit original library check
entries=72 categories=12 tags=146 with_variables=37 with_cover=60 body_chars=4088
validation issues: 0
duplicate ids: 0
without cover: 12
category 古风场景: 6
tag 清晨: 4
search_all "清晨 镜头": 2
distinct variables: 16
markdown round-trip entries: 72
```

## 风格预设（0.6.0）

内置 10 种视觉风格预设（磨砂色散插画、半写实幻想CG、翠湖珊瑚厚涂、
重工朋克、冷白水粉电影、逆光剧场动画、斜光块面插画、赛璐璐三渲二、
毛绒定格微缩、淡彩手绘绘本），每种带配色色值与占比、材质关键词、
生成参数（`--p`/`--sref` 风格码）与适用题材，描述文字为本项目自写。

```moonbit
let styles = @promptkit.builtin_styles()          // 10 种
let felt = @promptkit.find_style("felt-stop-motion")
let picks = @promptkit.recommend_styles("一只橘猫在窗边") // 按题材推荐
let prompt = @promptkit.style_prompt(styles[5], "教室窗边的少女")
```

每种风格另有 3 条本仓库原创示例提示词（共 30 条，编号 `ST01-01`…
`ST10-03`），见 `examples/styles-library.txt`，可用
`moon run cmd/styles` 以库本身解析校验（validate 0 问题）。
Web UI 里可按风格筛选（分类/标签下面一行风格 chips，与搜索叠加），
风格卡片点选即筛选，参数一键复制；205 条严格匹配——正文真有该画风
关键词的才归入该风格，不按分类凑数（负面词里的画风词不算），没有或
较少的风格由每种 3 条原创示例补齐，卡片标明来源（原库匹配/原创
示例）；想用某种风格时，风格码可单独复制粘到任意提示词末尾。

## Web 演示 UI

[`examples/web/index.html`](examples/web/index.html) 是仓库自带的演示
界面（提示词小屋同款浅粉动漫风、强制浅色、零依赖、移动端不溢出）：内置作者本人 205 条视频提示词
（原仓库 apimodels/muse-video-prompts，同为作者账号）与本项目生成的
187 张封面缩略图（内嵌于 `examples/web/covers-*.js`，8 条同系列复用代表图，
10 条封面待定显示占位并标注），搜索（多词 AND，与 `search_all` 一致）、
分类/标签/风格筛选、只看有封面、收藏、随机一条、详情展开、一键复制提示词。卡片封面位用
条目的 `cover` 字段；72 条原创示例库仍在 `examples/library.txt`。
内置共 235 条（205 条 + 30 条原创风格示例）。

顶部三个页签：「提示词库」浏览筛选；「一句话生成」输入一句想法，
选风格（电影感剧情 + 10 种风格预设，带风格码）、时长、画幅、运镜，
本地模板扩成带人物/场景/动作/风格/镜头/负面分段的完整提示词
（库函数 `expand_idea`，不调用模型），可复制；「我的」保存自存的
生成结果与收藏（本机保存）。

导入自己的库：点「导入我的库」选 `.txt`（PromptKit 文本格式）或
`.json`（`export_json` 输出），页面在本地解析展示，不上传任何数据；
点「恢复内置库」回到内置 205 条。直接用浏览器打开该文件就能看，
不需要起服务。

## 架构设计

```text
纯文本库 ──parse_library──▶ Array[Entry] ──┬─ search / search_all / filter_*
                                           ├─ extract_variables / fill_template
                                           ├─ dedupe / validate / stats
                                           ├─ tag_counts / category_counts / variable_names
                                           └─ export_markdown（回读）/ export_json
```

- **纯函数、零依赖**：全部逻辑是纯 MoonBit + 核心库，`moon.mod`
  不声明任何第三方依赖；输入是字符串、输出是值，不改入参。
- **MoonBit 生态**：标准 `moon.mod`/`moon.pkg` 结构，`moon check` /
  `moon test` / `moon run cmd/main` 均可直接运行；尚未发布到
  mooncakes.io（见路线图），目前以 clone 仓库使用为主，也可把
  `promptkit.mbt` 与 `analytics.mbt` 放入自己的 MoonBit 模块同包使用。
- **容错优先**：中英文元数据键、多种标签分隔符、CRLF、前言忽略、
  无编号自动编号——真实个人库什么样就吃什么样，不要求先清洗。
- **不静默出错**：填充缺变量保留占位符并报告；校验把问题列成清单，
  而不是抛错中断整库处理。
- **可回读导出**：Markdown 导出即保存格式，解析回来与原条目相等，
  测试里有 round-trip 断言。

## 项目结构

```text
moon.mod                 模块声明（sans/promptkit）
promptkit.mbt            核心库：解析/搜索/填充/校验/导出
analytics.mbt            分析模块：多词搜索/频次表/变量索引
styles.mbt               风格预设：10 种风格/推荐/风格提示词/一句话生成 expand_idea
promptkit_test.mbt       核心黑盒测试（11 个）
analytics_test.mbt       分析模块黑盒测试（4 个）
cover_test.mbt           封面支持黑盒测试（4 个）
styles_test.mbt          风格预设黑盒测试（5 个）
cmd/main/main.mbt        可运行示例
examples/sample.txt      样例提示词库（格式演示）
examples/library.txt     72 条原创示例库（12 分类）
examples/styles-library.txt 30 条原创风格示例（10 种 × 3）
cmd/library/main.mbt    用库校验原创示例库
cmd/styles/main.mbt     用库校验风格预设与原创风格示例
examples/web/index.html  Web 演示 UI（235 条 + 封面，数据同 export_json）
examples/web/covers-*.js   187 张封面缩略图（base64 内嵌，离线可看）
CHANGELOG.md             更新记录
CONTRIBUTING.md          参与贡献说明
LICENSE                  MIT
```

## 已知边界

- 库函数接收文本字符串，不直接读文件（MoonBit 标准库文件 IO
  在生态包中）；把文件内容读入后传给 `parse_library` 即可。
- `stats.total_body_chars` 按 UTF-16 code unit 计长。
- 搜索是子串匹配，不是分词/语义搜索；`search_all` 是多词 AND。
- 不调用模型 API、不生成图片/视频；生成环节交给使用者的工具链。
  封面只存路径/URL 引用，图片文件本身不进库。

## 路线图

- [ ] 命令行工具：读文件 → 搜索/填充 → 输出（生态文件 IO 包）
- [ ] 变量默认值语法 `{{变量=默认值}}`
- [ ] 按标签组合的随机抽取（抽一套提示词组合）
- [ ] 发布到 mooncakes.io 供其他 MoonBit 项目依赖

## 参与贡献

见 [CONTRIBUTING.md](CONTRIBUTING.md)。更新记录见
[CHANGELOG.md](CHANGELOG.md)。

## 开源合规

本仓库的代码、文档与 Web 演示 UI 均为原创自写，以 MIT 许可证
开源（见 [LICENSE](LICENSE)）。UI 内置的 205 条提示词为作者本人
作品（原仓库 apimodels/muse-video-prompts，同为作者账号），封面图
为本项目生成；72 条示例库为本仓库作者自写。只接受原创贡献，
不接受复制第三方代码或数据。

## 说明

- 本项目为 MoonBit 线上开源黑客松参赛作品：MoonBit 为主要实现
  语言，含 README、可运行示例与测试；代码与文档由 AI 辅助编程，
  并由作者核对后提交。

## 许可证

MIT，见 [LICENSE](LICENSE)。
