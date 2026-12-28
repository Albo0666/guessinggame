.PHONY: all FORCE

all: README.md

README.md: guessinggame.sh makefile FORCE
	@printf '%s\n' '# Guessing Game' '' 'A Bash game in which you guess how many regular files are in the current directory.' '' '## How to play' '' '1. Open a terminal in the project directory.' '2. Run: `bash guessinggame.sh`' '3. Enter your guess and follow the hints until you find the correct number.' '' '## Requirements' '' '- Bash' '- GNU Make' '' '## Project information' '' > README.md
	@printf 'Generated on: %s\n' "$$(date '+%Y-%m-%d %H:%M:%S %Z')" >> README.md
	@printf 'Lines in guessinggame.sh: %s\n' "$$(wc -l < guessinggame.sh | tr -d '[:space:]')" >> README.md

FORCE:
