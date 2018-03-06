BRANCH=release/1.0
VIGNETTES_WARNING=This page has been generated automatically from a package vignette. Please do not edit, since your modifications will later be removed.

all: vignettes

vignettes: biodb
	for f in $</vignettes/*.Rmd ; do g=$$(grep '^title:' $$f | sed 's/^title: *"\(.*\)"$$/\1/').md ; echo "$(VIGNETTES_WARNING)" >"$$g" ; sed -e '/^---$$/,/^---$$/d' -e 's/^```{r}/```r/' "$$f" >>"$$g" ; done
	cp biodb/vignettes/class.svg .

biodb:
	git clone -b $(BRANCH) --single-branch https://github.com/pkrog/biodb.git

clean:
	$(RM) -r biodb

.PHONY: all clean
