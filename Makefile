CC := clang
CFLAGS := -Wall -Wextra

TARGET := amlreader
ifeq ($(OS),Windows_NT)
	TARGET := $(addsuffix .exe,$(TARGET_NAME))
endif

BUILD_DIR := build
SRC := $(foreach x, ., $(wildcard $(addprefix $(x)/*,.c*)))
OBJ := $(addprefix $(BUILD_DIR)/, $(addsuffix .o, $(notdir $(basename $(SRC)))))

.PHONY: all
all: $(TARGET)

.PHONY: clean
clean:
	@rm -rf $(BUILD_DIR)

$(TARGET): $(OBJ)
	@printf " LD $(TARGET)\n"
	@$(CC) $(CXXFLAGS) -o $@ $(OBJ)

$(BUILD_DIR)/%.o: %.c*
	@mkdir -p $(BUILD_DIR)
	@printf " CC $<\n"
	@$(CC) $(CFLAGS) -c $< -o $@
