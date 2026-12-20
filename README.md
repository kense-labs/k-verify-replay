# k-verify-replay

K0865 · 反例轨迹重放 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

反例轨迹确定性重放器，在有界计数器状态机上依次施加动作序列并验证是否复现目标违背状态。

## 架构与安装

根门面 [`verify_replay.k`](verify_replay.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import verify_replay;`：

```sh
k add kense-labs/k-verify-replay --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](verify_replay.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：初始值、3 步动作序列（+1/-1/noop/illegal）与目标边界共 32 组轨迹重放验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
