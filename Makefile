
CC = gcc
CFLAGS = -Wall -Wextra -I"CS50 Library"
LIB = CS50 Library/cs50.c

.PHONY: clean

.DEFAULT_GOAL := help

help:
	@echo "Usage: make filename"

%:
	@if [ "$@" = "help" ] || [ "$@" = "clean" ]; then exit 0; fi
	@SOURCE=$$(find . -path "./.git" -prune -o -path "./CS50 Library" -prune -o -type f -name "$@.c" -print -quit); \
	if [ -z "$$SOURCE" ]; then \
		echo "Error: $@.c not found!"; \
		exit 1; \
	fi; \
	$(CC) $(CFLAGS) "$$SOURCE" "$(LIB)" -o "$@"

clean:
	clean:
	@find . -maxdepth 1 -type f -executable ! -name 'Makefile' ! -name '*.sh' -delete