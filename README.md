# k-pixels-convert

K1424 · 颜色空间转换 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

纯 K 像素颜色空间转换器，支持 RGB->Gray(BT.601)、RGB->YCbCr 与 RGB->HSV 定点转换，强制 0..255 通道边界检查。

## 架构与安装

根门面 [`pixels_convert.k`](pixels_convert.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import pixels_convert;`：

```sh
k add kense-labs/k-pixels-convert --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](pixels_convert.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：目标空间模式(0..3)与 RGB 通道合法/越界组合共 32 组转换验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
