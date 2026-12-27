SHELL  := /bin/bash

RDF    = rdf
RAPPER = rapper
DOT    = dot
PANDOC = pandoc
RSYNC  = rsync
ME     = visualization
SITE   = doriantaylor.com:ms/vocab/

target: variants dot readme

variants:
	$(RDF) serialize --input-format=rdfa --host-language=xhtml1 --output-format=turtle -o $(ME).ttl $(ME).xhtml
	$(RAPPER) -i turtle -o rdfxml $(ME).ttl > $(ME).rdf

dot:
	find * -maxdepth 0 -type f -name "$(ME)*.dot" | while read i ; do $(DOT) -Tsvg -o `echo $$i | sed 's/dot$$/svg/'` $$i ; $(DOT) -Tpng -o `echo $$i | sed 's/dot$$/png/'` $$i ; done

readme:
	$(PANDOC) -f html -t gfm $(ME).xhtml > README.md

push:
	$(RSYNC) -avzc --progress $(ME)* $(SITE)

clean:
	rm -f $(ME)*.{rdf,ttl,svg,png}
