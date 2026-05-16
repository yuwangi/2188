FROM --platform=linux/x86_64 ubuntu:22.04

# 安装必要的编译和调试工具
RUN apt-get update && apt-get install -y \
    build-essential \
    gdb \
    gdbserver \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app

# 编译代码
RUN make clean && make
