#
# Task runner for this project's development lifecycle.
#

.PHONY: format help

help:
	@echo "Available targets:"
	@echo "  format  - Format the Markdown files"
	@echo "  help    - Show this help message"

format:
	./run/format
