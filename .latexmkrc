# Always build with XeLaTeX (the class needs system-independent bundled fonts via fontspec).
$pdf_mode = 5;
$dvi_mode = 0;
$postscript_mode = 0;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error %O %S';
# Keep intermediate files out of the repository root, including editor builds.
$out_dir = "build";
