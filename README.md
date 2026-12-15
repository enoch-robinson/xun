# XUN · 巽

*Be the wind.*

XUN 是一款使用 Rust 编写、兼容 Xray REALITY 的代理程序。本仓库用于分发可执行文件、容器镜像和部署模板。

## 下载与校验

从 [Releases](https://github.com/enoch-robinson/xun-release/releases) 选择版本，下载对应的二进制和同名 `.sha256` 文件。Linux 提供 `x86_64` 和 `aarch64`，macOS 提供 `aarch64`，Windows 提供 `x86_64.exe`。在下载目录执行以下命令，输入所选版本号（不含 `v`）：

```sh
read -r version
file="xun-${version}-linux-$(uname -m)"
sha256sum -c "$file.sha256" && chmod +x "$file" && "./$file" --version
```

以上示例适用于 Linux。下载其他平台的文件时，请使用相应平台的 SHA-256 工具核对摘要。XUN 采用 MIT 许可证。运行 `xun --license` 或 `docker compose run --rm xun --license` 查看完整声明。再分发时请保留版权和许可声明。

## Docker Compose

在包含 `compose.yaml` 的目录中操作。准备好带鉴权的服务端配置，监听 `0.0.0.0:8443`，确保容器用户 `65532:65532` 可读。不要将凭据提交到仓库。

```sh
export XUN_CONFIG=/etc/xun/config.json
export XUN_PORT=127.0.0.1:10443
docker compose pull
docker compose run --rm xun validate -c /etc/xun/config.json
docker compose up -d
docker compose logs --tail 50 xun
```

示例仅绑定本机。对外开放前检查鉴权和防火墙，明确设置 `XUN_PORT`；未设置新旧端口变量时，模板默认对外发布 TCP 443。生产环境建议用 `XUN_IMAGE` 指定 `ghcr.io/enoch-robinson/xun` 的版本标签或镜像摘要。镜像支持 Linux amd64 和 arm64。

从旧版迁移时，保留原配置和镜像摘要，先停止旧服务再切换，避免端口冲突。回滚时执行 `docker compose down`，再用原配置和原镜像启动。
