CC ?= gcc
CFLAGS ?= -Wall -Wextra -O0 -g
LDFLAGS ?=
OUT ?= $(DIR)/app

# 対象ディレクトリ（make run DIR=lesson1 みたいに指定）
DIR ?= .
SRC := $(wildcard $(DIR)/*.c)
OBJ := $(SRC:.c=.o)

.PHONY: all run debug clean rebuild asan

all: $(OUT)

$(OUT): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^ $(LDFLAGS)

%.o: %.c
	$(CC) $(CFLAGS) -c -o $@ $<

run: all
	./$(OUT) $(ARGS)

debug: all
	gdb --quiet --args ./$(OUT) $(ARGS)

asan: CFLAGS += -fsanitize=address -fno-omit-frame-pointer
asan: LDFLAGS += -fsanitize=address
asan: rebuild

clean:
	rm -f $(OUT) $(OBJ)

rebuild: clean all