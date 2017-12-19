all: Vignettes.md

Vignettes.md: biodb write-vignettes-page.sh
	cd $< && git pull
	bash write-vignettes-page.sh $</inst/doc >$@

biodb:
	git clone -b master --single-branch https://github.com/pkrog/biodb.git

clean:
	$(RM) -r biodb

.PHONY: all clean
