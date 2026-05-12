# ============================================================
# Makefile – Hybrid Inventory Manager
# C files compiled as C, C++ files compiled as C++.
# Both object files are linked into one executable.
# ============================================================

CXX      := g++
CC       := gcc

CFLAGS   := -Wall -Wextra -std=c11   -Iinclude
CXXFLAGS := -Wall -Wextra -std=c++17 -Iinclude

TARGET   := inventory_manager
OBJDIR   := build

C_SRCS   := src/inventory.c
CXX_SRCS := src/InventoryManager.cpp src/main.cpp

C_OBJS   := $(patsubst src/%.c,  $(OBJDIR)/%.o, $(C_SRCS))
CXX_OBJS := $(patsubst src/%.cpp,$(OBJDIR)/%.o, $(CXX_SRCS))

ALL_OBJS := $(C_OBJS) $(CXX_OBJS)

# ---- Default target ----
all: $(OBJDIR) $(TARGET)

$(TARGET): $(ALL_OBJS)
	$(CXX) $(CXXFLAGS) -o $@ $^
	@echo "Build successful -> $(TARGET)"

# ---- Compile C sources ----
$(OBJDIR)/%.o: src/%.c
	$(CC) $(CFLAGS) -c $< -o $@

# ---- Compile C++ sources ----
$(OBJDIR)/%.o: src/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# ---- Create build dir ----
$(OBJDIR):
	mkdir -p $(OBJDIR)

# ---- Run the program ----
run: all
	./$(TARGET)

# ---- Clean build artifacts (keep data file) ----
clean:
	rm -rf $(OBJDIR) $(TARGET)

# ---- Clean everything including data ----
cleanall: clean
	rm -f inventory.dat

.PHONY: all run clean cleanall
