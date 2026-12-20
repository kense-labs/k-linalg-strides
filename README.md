# k-linalg-strides

K1619 · 张量步幅视图 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

二维张量步幅视图（Strided View）边界验证、连续性判定与安全索引偏移计算。

## 架构与安装

根门面 [`linalg_strides.k`](linalg_strides.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import linalg_strides;`：

```sh
k add kense-labs/k-linalg-strides --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](linalg_strides.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：缓冲区长度、偏移、形状与步幅组合共 48 组状态，检验最大触达下标不越界。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
