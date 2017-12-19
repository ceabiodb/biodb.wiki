all: vignettes.md

vignettes.md: vignettes write-vignettes-page.sh
	bash write-vignettes-page.sh $< >$@

vignettes: biodb
	[ -d $@ ] || mkdir $@
	cd $< && git pull
	cp $</inst/doc/*.html $@/

biodb:
	git clone -b master --single-branch https://github.com/pkrog/biodb.git

clean:
	$(RM) -r biodb

.PHONY: all vignettes clean
