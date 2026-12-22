.PHONY: all book assignments clean

all: book assignments

book:
	cd book && latexmk -pdf -interaction=nonstopmode main.tex

assignments:
	cd formative-assignments && for f in unit1 unit2 unit3; do latexmk -pdf -interaction=nonstopmode $$f.tex; done

clean:
	cd book && latexmk -c
	cd formative-assignments && latexmk -c
