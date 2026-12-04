SHELL = /bin/sh

manual: 
	pdflatex manual
	make biblio
	makeindex manual
	pdflatex manual
	make biblio
	makeindex manual
	pdflatex manual

update:
	pdflatex manual

bib:
	sh loopchapterbib;

biblio:	
	bibtex linearsystems/linearsystems
	bibtex timeintegration/timeintegration
	bibtex fct/fct
	bibtex fem/pfem
	bibtex faceandedgeelements/faceandedgeelements

chmod:
	chmod -R ug+rw,o= .
	chmod ug=rwx figs

install:
	mv manual.pdf ../ElmerSolverManual.pdf

clean:
	/bin/rm -f *~ .*~ *.log *.aux *.bbl *.blg *.toc *.ilg *.idx *.ind *.out *.dvi
	/bin/rm -f */*~ */.*~ */*.aux */*.bbl */*.blg */*.log 
