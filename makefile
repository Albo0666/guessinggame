.PHONY: all FORCE

all: README.md

README.md: guessinggame.sh makefile FORCE
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@echo "A Bash game where you guess the number of files in the current directory." >> README.md
	@echo "" >> README.md
	@echo "## Run the game" >> README.md
	@echo "" >> README.md
	@echo '`bash guessinggame.sh`' >> README.md
	@echo "" >> README.md
	@echo "## Project information" >> README.md
	@echo "" >> README.md
	@echo "Make executed on: $$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@echo "" >> README.md
	@echo "Lines in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

FORCE:
