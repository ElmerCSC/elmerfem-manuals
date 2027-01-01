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
	bibtex arterybc/arterybc
	bibtex artifcomp/artifcomp
	bibtex AdvectionReaction/AdvectionReaction
	bibtex electricforce/electricforce
	bibtex electrokinetics/electrokinetics
	bibtex linearplate/linearplate
	bibtex linearrestriction/linearrestriction
	bibtex FlowSolve/FlowSolve
	bibtex PoissonBoltzmann/PoissonBoltzmann
	bibtex ReynoldsSolver/ReynoldsSolver
	bibtex acoustics/acoustics
	bibtex vectorhelmholtz/vectorhelmholtz
	bibtex shell/shell
	bibtex stresssolve/stresssolve
	bibtex circuitsanddynamics/circuitsanddynamics
	bibtex magnetodynamics/magnetodynamics
	bibtex battery/battery
	bibtex HeatSolve/HeatRadiation

chmod:
	chmod -R ug+rw,o= .
	chmod ug=rwx figs

view:
	acroread manual.pdf

install:
	mv manual.pdf ../ElmerModelsManual.pdf

clean:
	/bin/rm -f *~ .*~ *.log *.aux *.bbl *.blg *.toc *.ilg *.idx *.ind
	/bin/rm -f */*~ */.*~ */*.aux */*.bbl */*.blg */*.log 




