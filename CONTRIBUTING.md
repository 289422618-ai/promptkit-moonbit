# 参与贡献

感谢你对 PromptKit 的兴趣。这是一个零依赖的 MoonBit 小库，
贡献时请保持同样的克制：边界小、能跑、能测。

## 开发环境

```bash
curl -fsSL https://cli.moonbitlang.com/install/unix.sh | bash
export PATH="$HOME/.moon/bin:$PATH"
moon version
moon check   # 类型检查
moon test    # 全部黑盒测试
moon run cmd/main
```

## 约定

- **零依赖**：只用 MoonBit 核心库，不在 `moon.mod` 里加第三方依赖；
  确实需要时先开 Issue 讨论。
- **纯函数**：库函数不改入参、不做 IO；文件读写放在 `cmd/` 层。
- **容错优先**：解析要吃得下真实个人库的写法（中英文键、多种
  分隔符、CRLF），新格式先在 README 输入格式一节写明。
- **不静默出错**：缺变量、重复编号等问题要报告，不要悄悄吞掉。
- **每个新公开函数配黑盒测试**：加到对应的 `*_test.mbt`，
  命名沿用 `test "功能: 场景"`。
- **文档同步**：改 API 就同步 README 的 API 表与 CHANGELOG。

## 提交

1. Fork 后开分支，改动尽量小而完整（一件事一个 PR）。
2. PR 描述写清：解决什么问题、怎么验证（`moon test` 结果）。
3. 涉及许可证或来源的移植代码，须在 PR 中说明来源与许可证。

## 许可证

提交即表示你同意你的贡献以 MIT 许可证发布，见 [LICENSE](LICENSE)。
