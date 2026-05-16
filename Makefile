UNAME_S := $(shell uname -s)

ifeq ($(UNAME_S),Darwin)
    CC = x86_64-linux-musl-gcc
    GDB = x86_64-elf-gdb
else
    CC = gcc
    GDB = gdb
endif

CFLAGS = -g -Wall -static
TARGET = helloworld

all: $(TARGET)

$(TARGET): hello.c
	$(CC) $(CFLAGS) -o $(TARGET) hello.c

run: $(TARGET)
ifeq ($(UNAME_S),Darwin)
	@echo "macOS 检测：使用 Docker 环境运行 x86_64 程序..."
	docker build --platform=linux/x86_64 -t helloworld_debug .
	docker run --platform=linux/x86_64 --rm helloworld_debug ./$(TARGET)
else
	qemu-x86_64 ./$(TARGET)
endif

debug: $(TARGET)
	@echo "================================================================"
	@echo "Starting QEMU GDB stub on port 1234..."
	@echo "如果你在另一个终端，请运行以下指令连接 GDB："
	@echo "  $(GDB) -ex 'target remote localhost:1234' $(TARGET)"
	@echo "================================================================"
ifeq ($(UNAME_S),Darwin)
	@echo "macOS: 在 Docker 容器中启动 gdbserver..."
	docker build --platform=linux/x86_64 -t helloworld_debug .
	docker run --platform=linux/x86_64 --rm --cap-add=SYS_PTRACE --security-opt seccomp=unconfined -p 1234:1234 helloworld_debug gdbserver 0.0.0.0:1234 ./$(TARGET)
else
	qemu-x86_64 -g 1234 ./$(TARGET)
endif

clean:
	rm -f $(TARGET)
