.PHONY: all main p7 pfa clean clean_main clean_p7 clean_pfa dev

HUGO_ENV:=production
# Pinned Hugo + Dart Sass, shared with Netlify (see bin/hugo)
HUGO:=./bin/hugo

all: main p7 pfa

main p7 pfa:
	$(HUGO) --minify --environment=$(HUGO_ENV) --source=$@

clean: clean_main clean_p7 clean_pfa

clean_main clean_p7 clean_pfa:
	rm -rf $(subst clean_,,$@)/public

dev:
	npx run-pty % \
		npx netlify-cms-proxy-server % \
		$(HUGO) server --buildDrafts --port=1313 --source=main % \
		$(HUGO) server --port=1314 --source=p7 % \
		$(HUGO) server --port=1315 --source=pfa
