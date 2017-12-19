vignettes_dir=$1

cat <<EOF
VIGNETTES
=========

EOF

for f in $vignettes_dir/*.html ; do
	echo " * [$f](http://htmlpreview.github.io/?https://github.com/pkrog/biodb/blob/master/inst/doc/$(basename $f))."
done
