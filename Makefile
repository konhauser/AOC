# Compiler + flags
CXX      := g++
CXXFLAGS := -std=c++20 -O2 -Wall -Wextra -pedantic

# Directories
SRC_DIR   := src
INPUT_DIR := input
BIN_DIR   := bin

# All day*.cpp in src/  -> day01, day02, ...
DAYS      := $(patsubst $(SRC_DIR)/%.cpp,%,$(wildcard $(SRC_DIR)/day*.cpp))
BINARIES  := $(addprefix $(BIN_DIR)/,$(DAYS))

# Default: build all days
all: $(BINARIES)

# Rule: src/dayXX.cpp -> bin/dayXX
$(BIN_DIR)/%: $(SRC_DIR)/%.cpp | $(BIN_DIR)
	$(CXX) $(CXXFLAGS) $< -o $@

# Ensure bin/ exists
$(BIN_DIR):
	mkdir -p $(BIN_DIR)

# Tell people how to use run if they just do `make run`
run:
	@echo "Usage:"
	@echo "  make run-01      # build & run day01 with input/day01.txt"
	@echo "  make run-02      # build & run day02 with input/day02.txt"
	@echo "  ..."

# Pattern: make run-01, run-02, ...
run-%: $(BIN_DIR)/day%
	./$(BIN_DIR)/day$* < $(INPUT_DIR)/day$*.txt

# Clean up binaries
clean:
	rm -rf $(BIN_DIR)

.PHONY: all run clean run-%

