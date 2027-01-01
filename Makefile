PAGES=$(subst .md,.html,$(shell find . -name "*.md"))
OPTS=-s --toc -f markdown+auto_identifiers-smart -t html --math-method=mathjax\
		 	--template=template.html\
			--include-before=before-header.html\
			--lua-filter=callouts.lua
# TODO: include anchors for sections since u forgot
PORT=8080

all: refresh

refresh: $(PAGES)
force-build: clean refresh

%.html: %.md
	pandoc $(OPTS) -o $@ $^

clean:
	rm -f $(PAGES)

run:
	python -m http.server $(PORT)
