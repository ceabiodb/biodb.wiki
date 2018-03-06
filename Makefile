BRANCH=release/1.0

all: Vignettes.md

Vignettes.md: vignettes write-vignettes-page.sh
	cd $< && git pull
	bash write-vignettes-page.sh vignettes/* >$@

vignettes: biodb
	mkdir $@
	make -C biodb install
	make -C biodb vignettes
	cp $</inst/doc/*.html $@/.

biodb:
	git clone -b $(BRANCH) --single-branch https://github.com/pkrog/biodb.git

clean:
	$(RM) -r biodb vignettes

.PHONY: all clean
