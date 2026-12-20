# k-education-examples

K1970 · 示例目录生成 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

教学示例仓库目录生成器，要求每个必选示例均成功编译且至少含一个可运行示例，发现编译失败必选示例立即阻断。

## 架构与安装

根门面 [`education_examples.k`](education_examples.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import education_examples;`：

```sh
k add kense-labs/k-education-examples --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](education_examples.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：示例编译状态与必选/可选标记组合共 16 组示例索引验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
