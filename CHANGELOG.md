# 更新记录

本项目遵循语义化版本（主版本.次版本.修订号）。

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
