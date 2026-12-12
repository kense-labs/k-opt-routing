# 路径优化接口草案

建议导入名为 `opt_routing`。以下为讨论用伪签名，未承诺 K ABI。

```text
plan_routes(input, options) -> Result
routing_diagnostic(error) -> Diagnostic
```

| 契约 | 含义 |
| --- | --- |
| 输入 | 目标函数与约束，首个夹具使用「为路径优化构造最小有效目标函数与约束，调用 plan_routes。对照组覆盖已知最优小实例与矛盾约束」 |
| 成功 | 返回候选解和求解状态，可按[验收用例](ACCEPTANCE.md)复核 |
| 失败 | 保留错误分类和出错上下文。不可行问题不得报告最优解 |
| 生命周期 | 调用方持有输入。跨调用保存的数据须显式复制或转移所有权 |
