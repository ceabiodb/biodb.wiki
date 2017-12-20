vignettes_dir=$1

cat <<EOF
VIGNETTES
=========

Vignettes are R style HOW-TO pages, containing code examples that are executed and whose output is integrated inside the vignette itself.
Thus you are 

You can find the same vignettes again from inside R by running the command \`vignette()\`.
To get all vignette for the *biodb* package while in R, run the following command:
\`\`\`bash
vignette(package = 'biodb')
\`\`\`

Here are links to all vignettes available in *biodb*:

EOF

for f in $vignettes_dir/*.html ; do
	rmd_file=$(echo $f | sed 's/\.html$/.Rmd/')
	title=$(grep VignetteIndexEntry $rmd_file | sed 's/^%.*{\(.*\)}$/\1/')
	echo " * [$title](http://htmlpreview.github.io/?https://github.com/pkrog/biodb/blob/master/inst/doc/$(basename $f))."
done
