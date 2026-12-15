include .env

.PHONY: pdf booklet

pdf:
	latexmk -lualatex -jobname=$(NAME) main.tex
booklet: pdf
	latexmk -lualatex -jobname=$(NAME)-booklet booklet.tex
