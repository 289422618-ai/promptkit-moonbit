# PromptKit — 提示词库文本工具（MoonBit）

作者：San's · 许可证：MIT

一个零依赖的 MoonBit 库 + 可运行示例，用来管理纯文本提示词库：
解析、搜索、按标签/分类筛选、提取并填充 `{{变量}}`、去重、校验、
统计，以及导出 Markdown（可回读）/ JSON。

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
moon test           # 11 个黑盒测试
moon check          # 类型检查
```

## 输入格式

一条条目如下，条目之间用单独一行 `===` 分隔（新 `## ` 标题也会自动
开始新条目，分隔行可省）：

```text
## MV206 | 九秒特写
tags: 人像, 特写, 9s
category: 视频
---
{{角色}} 正对镜头 9 秒，{{镜头}} 固定不动。
===
## MV207 | 城市夜驾
标签：汽车，夜景、运镜
分类：视频
---
一辆 {{车型}} 穿过 {{城市}}，湿润路面倒映霓虹。
===
## 无编号草稿
只有正文、没有元数据也可以，会自动编号 P3。
```

规则：

- 标题行 `## 编号 | 标题`，编号可省（自动 `P1`、`P2`…）。
- 元数据键支持 `tags:` / `tag:` / `标签:` / `标签：` 与
  `category:` / `分类:` / `分类：`；标签分隔符支持 `, ， 、 ; ；`。
- `---` 分隔元数据与正文；没有元数据时正文可直接写。
- 第一个标题之前的文字视为前言，忽略。支持 CRLF 换行。
- 完整样例见 [`examples/sample.txt`](examples/sample.txt)。

## API（`promptkit.mbt`）

| 函数 | 作用 |
|---|---|
| `parse_library(text)` | 解析文本库为 `Array[Entry]` |
| `search(entries, query)` | 大小写不敏感子串搜索（编号/标题/分类/标签/正文） |
| `filter_by_tag` / `filter_by_category` | 精确筛选（大小写不敏感） |
| `find_by_id(entries, id)` | 按编号查找，返回 `Entry?` |
| `extract_variables(body)` | 提取 `{{变量}}` 名，去重保序 |
| `fill_template(body, values)` | 填充变量；缺失的保留占位符并在 `missing` 里报告 |
| `dedupe(entries)` | 按正文去重（空正文按标题），保留首条 |
| `duplicate_ids(entries)` | 列出重复编号 |
| `validate(entries)` | 空标题/空正文/无标签/重复编号的问题清单 |
| `stats(entries)` | 条目数、分类数、标签数、正文总长、含变量条数 |
| `sort_by_id` / `sort_by_title` | 字典序排序副本，不改原数组 |
| `export_markdown(entries)` | 导回文本库格式，解析结果与原条目一致（round-trip） |
| `export_json(entries)` / `json_escape(s)` | 导出 JSON 数组 / 转义字符串 |

注意一个 MoonBit 细节：字符串的 `Compare` 是 shortlex（短的在前），
直接用会把 `P3` 排到 `MV206` 前面；本库排序用 `lexical_compare`
做真正的字典序，代码里有注释说明。

## 示例输出（`moon run cmd/main`，节选）

```text
PromptKit demo
entries=3 categories=2 tags=8 with_variables=3 body_chars=270

Search "night":
  [MV207] City night drive (tags: 汽车, 夜景, 运镜)

Variables in MV207: 车型, 城市
Filled: A Mercedes-AMG GT 50 crosses 雨后的城市街道 at night, ...
Missing: 0
Validation issues: 0
```

## 项目结构

```text
moon.mod                 模块声明（sans/promptkit）
promptkit.mbt            库源码（全部逻辑，纯 MoonBit，零依赖）
promptkit_test.mbt       黑盒测试（11 个）
cmd/main/main.mbt        可运行示例
examples/sample.txt      样例提示词库
LICENSE                  MIT
```

## 说明

- 本项目为 MoonBit 线上开源黑客松参赛作品方向制作：MoonBit 为主要
  实现语言，含 README、可运行示例与测试，AI 辅助编程并由作者核对。
- 已知边界：库函数接收文本字符串，不直接读文件（MoonBit 标准库
  文件 IO 在生态包中）；把文件内容读入后传给 `parse_library` 即可。
  `stats.total_body_chars` 按 UTF-16 code unit 计长。
