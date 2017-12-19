outdir=$1

cat <<EOF
VIGNETTES
=========

EOF

for f in $outdir/*.html ; do
	echo " * [[$f|$f]]."
done
