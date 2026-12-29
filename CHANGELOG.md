# 更新记录

本项目遵循语义化版本（主版本.次版本.修订号）。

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
