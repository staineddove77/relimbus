PAGES=$(subst .md,.html,$(shell find . -name "*.md"))
OPTS=-s --toc -f markdown -t html --math-method=mathjax\
		 	--template=template.html\
			--include-before=before-header.html\
			--lua-filter=callouts.lua

all: refresh

refresh: $(PAGES)

%.html: %.md
	pandoc $(OPTS) -o $@ $^

clean:
	rm -f $(PAGES)
