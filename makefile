# Genere le README.md
.PHONY: all clean README.md

all: README.md

README.md:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Make was run on: $$(date)" >> README.md
	echo "" >> README.md
	echo "Number of lines of code in guessinggame.sh: $$(wc -l < guessinggame.sh | tr -d ' ')" >> README.md

clean:
	rm -f README.md
