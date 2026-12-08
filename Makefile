# make         -> build resume and copy to JustinBrantley_Resume.pdf
# make preview -> refresh the README images from the exported PDF
# make clean   -> remove temporary build artifacts
.PHONY: resume preview clean
resume:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error -output-directory=build resume.tex
	cp build/resume.pdf JustinBrantley_Resume.pdf
preview: JustinBrantley_Resume.pdf
	mkdir -p images
	pdftoppm -r 120 -png JustinBrantley_Resume.pdf images/resume_preview
clean:
	rm -rf build
	rm -f resume.aux resume.log resume.out resume.fls resume.fdb_latexmk resume.xdv resume.pdf resume.synctex*
