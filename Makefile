CC = gcc
CFLAGS = -Wall -Wextra -I"CS50 Library"
LIB = CS50 Library/cs50.c
BUILD = build

.PHONY: clean

%:
	@mkdir -p $(BUILD)
	@SOURCE=$$(find . -path "./$(BUILD)" -prune -o -path "./.git" -prune -o -type f -name "$@.c" -print -quit); \
	if [ -z "$$SOURCE" ]; then \
		echo "Error: $@.c not found!"; \
		exit 1; \
	fi; \
	$(CC) $(CFLAGS) "$$SOURCE" "$(LIB)" -o "$(BUILD)/$@"

clean:
	rm -rf $(BUILD)