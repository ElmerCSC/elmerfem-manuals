ElmerFEM Documentation
======================

Note: Full documentation compiled from this repository is available in: \
https://elmercsc.github.io/elmerfem-manuals/

* This repository includes the source files for building the Elmer manuals and tutorials listed below.
  ElmerSolver Manual, Elmer Models Manual, ElmerGrid Manual, MATC Manual, ElmerGUI Manual, Elmer Overview,
  Elmer Tutorials and Get Started manual are provided, together with the TeX Start and TeX Template guides.
  The TeX sources for ElmerParamManual and ElmerProgrammersTutorial are not part of this repository.
* The documentation here is licensed under Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0), see the file LICENSE.
* Elmer Models Manual and ElmerSolver Manual were held in a closed repository until Dec 2026. They
  are provided here under the same license, but CSC additionally withholds the copyright so that the documentation
  may be provided under different licences if needed.



Content of the directories
--------------------------

* elmersolver - latex input files to build ElmerSolver manual
* models - latex input files to build Elmer Models Manual
* elmergrid - latex input files to build ElmerGrid manual
* matc - latex input files to build the MATC manual
* overview - latex input files to build the Elmer Overview document
* elmer-getstart - Get Started with Elmer document
* elmergui - latex input files to build ElmerGUI manual
* tex-start - getting started with TeXworks and editing manuals
* tex-template - a template in TeXworks for building new tutorials
* tutorials-CL - latex input files to build tutorials manual without graphical user interface (command-line usage, files explained)
* tutorials-GUI - latex input files to build tutorials manual where ElmerGUI is used
* tutorials-CL-files - sample input output files related to the tutorials without using the graphical user interface 
* tutorials-GUI-files - sample input output files related to using ElmerGUI for the tutorials


Contributing 
------------
Elmer documentation tends to be partly outdated and lagging. Contributions to improve the documentation are welcome! When creating a pull request you will be prompted with information about the pull request to help in the review process.



Building in Linux
-----------------

- To build the documentation requires LaTex being installed.
- To create the documentation under Linux you can open a terminal window in the 'elmerfem-manuals' directory and type "source makedoc.sh".
- If you get an error like 'float.sty not found', then you may need to install the 'extra' package:   'sudo apt-get install texlive-latex-extra'.

Building in Windows
-------------------

- To build with LaTeX in Windows, install 'MikTex'.
- Msys2 has a bash shell that can run the 'source makedoc.sh' script.
- Installing Git usually also installs 'Git Bash' as a right click context menu selection and Git Bash can run the 'source makedoc' script.

TeXworks
--------

- TeXworks is a LaTex editor that can be used to edit a single manual.
- TeXworks can be used in Linux and in Windows.  For Windows, installing 'MikTex' will also TeXworks.
- Select 'pdfLaTeX+MakeIndex+BibTeX' in order to build a manual.
- It is suggested to use the TeXworks dictionary 'English - United Kingdom (en-GB) for spelling checks.
