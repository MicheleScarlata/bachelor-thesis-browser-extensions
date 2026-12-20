$pdflatex = 'pdflatex -synctex=1 -interaction=nonstopmode -file-line-error -shell-escape %O %S';
$xelatex  = 'xelatex  -synctex=1 -interaction=nonstopmode -file-line-error -shell-escape %O %S';
$latex    = 'latex    -synctex=1 -interaction=nonstopmode -file-line-error -shell-escape %O %S';

# Keep latexmk quiet but show errors
$quiet = 1;
