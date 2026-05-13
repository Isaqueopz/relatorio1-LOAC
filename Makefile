# Makefile para compilação do relatório LaTeX

TARGET = main
LATEX = pdflatex
BIBTEX = bibtex
LATEXFLAGS = -interaction=nonstopmode -file-line-error

all: $(TARGET).pdf

$(TARGET).pdf: $(TARGET).tex packages.tex references.bib
	$(LATEX) $(LATEXFLAGS) $(TARGET).tex
	$(BIBTEX) $(TARGET)
	$(LATEX) $(LATEXFLAGS) $(TARGET).tex
	$(LATEX) $(LATEXFLAGS) $(TARGET).tex

clean:
	rm -f $(TARGET).aux $(TARGET).log $(TARGET).bbl $(TARGET).blg $(TARGET).out
	rm -f $(TARGET).fdb_latexmk $(TARGET).fls $(TARGET).synctex.gz

clean-all: clean
	rm -f $(TARGET).pdf

.PHONY: all clean clean-all
