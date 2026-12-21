LATEX ?= tectonic

.PHONY: all article example dist clean

all: article example

article:
	mkdir -p build
	$(LATEX) -o build article.tex

example:
	mkdir -p example/build
	cd example && $(LATEX) -o build example.tex

# Include all figures used by article.tex, including the PDF plot.
PYTHON ?= python
dist:
	mkdir -p dist
	$(PYTHON) -m zipfile -c dist/misis-article.zip article.tex misisarticle.cls figures README.md LICENSE

clean:
	rm -rf build example/build dist
	rm -f *.aux *.log *.out *.toc *.bbl *.blg *.bcf *.run.xml *.xdv *.synctex.gz *.fls *.fdb_latexmk
	rm -f article.pdf example/example.pdf
