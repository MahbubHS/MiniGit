CC ?= cc
CFLAGS ?= -std=c11 -O2
CPPFLAGS ?=
WARNINGS = -Wall -Wextra -Wpedantic -Werror
INCLUDES = -Iinclude
SOURCES = $(wildcard src/*.c)
OBJECTS = $(patsubst src/%.c,build/%.o,$(SOURCES))
TARGET = minigit

.PHONY: all clean test

all: $(TARGET)

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) $(WARNINGS) $(OBJECTS) -o $@

build/%.o: src/%.c | build
	$(CC) $(CPPFLAGS) $(CFLAGS) $(WARNINGS) $(INCLUDES) -c $< -o $@

build:
	mkdir -p $@

test: $(TARGET)
	sh tests/test_cli.sh ./$(TARGET)

clean:
	rm -rf build $(TARGET)
