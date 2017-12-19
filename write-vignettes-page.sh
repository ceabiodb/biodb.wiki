outdir=$1

cat <<EOF
VIGNETTES
=========

EOF

for f in $outdir/*.html ; do
	echo " * [$f](https://cdn.rawgit.com/wiki/pkrog/biodb/$f)."
done
