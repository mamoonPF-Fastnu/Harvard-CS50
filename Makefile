
CC = gcc
CFLAGS = -Wall -Wextra -I"CS50 Library"
LIB = "CS50 Library/cs50.c"
BUILD = build

.PHONY: clean

# Prevent make from trying to compile the Makefile
Makefile: ;

%:
	@SOURCE=$$(find . -path "./.git" -prune -o -path "./$(BUILD)" -prune -o -path "./CS50 Library" -prune -o -type f -name "$@.c" -print -quit); \
	if [ -z "$$SOURCE" ]; then \
		echo "Error: $@.c not found!"; \
		exit 1; \
	fi; \
	$(CC) $(CFLAGS) "$$SOURCE" $(LIB) -o "$@"

clean:
	@find . -maxdepth 1 -type f -executable ! -name 'Makefile' -delete
	@rm -f $(BUILD)/*
	@echo "Executables and build folder cleared."
