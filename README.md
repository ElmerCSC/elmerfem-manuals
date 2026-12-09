Documentation for ElmerFEM software suite
=========================================

Full documentation is available in pdf and zip formats in:
https://elmercsc.github.io/elmerfem-manuals/


* This repository includes the source files for building most of the Elmer documentation.
  ElmerSolver Manual, Elmer Models Manual, ElmerGrid Manual, ElmerGUI Manual and Elmer Tutorials are provided.
* The documentation here is licensed under Creative Commons Attribution-ShareAlike 4.0 International (CC BY-SA 4.0), see the file LICENSE.
* Elmer Models Manuals and ElmerSolver manuals have been held in a closed repository till Dec 2026. They
  are also provided under the same license but additionally CSC witholds the copyright such that the documentation
  may be provided under different licences in the future. 

Content of the directories
--------------------------

* elmersolver - latex input files to build ElmerSolver manual
* models - latex input files to build Elmer Models Manual
* elmer-getstart - Get Started with Elmer document
* elmergui - latex input files to build ElmerGUI manual
* tex-start - getting started with TeXworks and editing manuals
* tex-template - a template in TeXworks for building new tutorials
* tutorials-CL - latex input files to build tutorials manual without graphical user interface (command-line usage, files explained)
* tutorials-GUI - latex input files to build tutorials manual where ElmerGUI is used
* tutorials-CL-files - sample input output files related to the tutorials without using the graphical user interface 
* tutorials-GUI-files - sample input output files related to using ElmerGUI for the tutorials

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
