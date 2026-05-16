# C Language HelloWorld for x86_64 QEMU Debugging

本项目提供一个标准的 C 语言 HelloWorld 示例，已为您配置好 `Makefile`。支持在 **macOS** 和 **Linux** 上编译并在 QEMU 环境中运行与调试。

请打包当前项目 到 /home/code/edk2/edk_hellword 文件夹下

## 🚀 快速开始

### 1. 编译项目
无论在什么系统，直接执行：
```bash
make
```

### 2. 运行程序
```bash
make run
```
- **macOS 用户**: 会**自动**调用 Docker 启动一个 x86_64 的 Linux 环境来执行程序。
- **Linux 用户**: 会直接利用系统自带的 `qemu-x86_64` 执行。

---

## 🛠 环境安装指令 (仅需一次)

### macOS (Apple Silicon/Intel)
1. **安装编译器**:
   ```bash
   brew install filosottile/musl-cross/musl-cross
   brew install x86_64-elf-gdb
   ```
2. **安装 QEMU 与 Docker**:
   ```bash
   brew install qemu
   # 同时也请确保安装并启动了 Docker Desktop
   ```

### Linux (Ubuntu/WSL)
```bash
sudo apt update
sudo apt install build-essential qemu-user gdb
```

---

## 🐛 如何进行 QEMU 调试 (Debug)

项目支持开启 QEMU 的 GDB stub 模式进行单步调试。

1. **终端 A：启动调试服务端**
   ```bash
   make debug
   ```

2. **终端 B：连接 GDB 客户端**
   - **macOS**: `x86_64-elf-gdb -ex 'target remote localhost:1234' helloworld`
   - **Linux**: `gdb -ex 'target remote localhost:1234' helloworld`

---

## 📂 项目结构
- `hello.c`: C 源代码。
- `Makefile`: 自动化编译与 QEMU 运行/调试脚本。
- `Dockerfile`: 为 macOS 用户提供的隔离运行环境镜像配置。
- `helloworld`: 编译生成的 x64 可执行文件。
