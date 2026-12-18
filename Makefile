SITE := build/site
META := build/meta

POSTS := $(wildcard posts/*.md)
STATIC := $(wildcard *.html js/*.js data/*.json images/* .well-known/*)

.DELETE_ON_ERROR:
.PHONY: all install clean

all: $(STATIC:%=$(SITE)/%) $(POSTS:%.md=$(SITE)/%.html) $(SITE)/data/posts.json $(SITE)/output.css

$(SITE)/%: %
	@mkdir -p $(@D)
	cp $< $@

$(SITE)/posts/%.html: posts/%.md templates/post.html
	@mkdir -p $(@D)
	pandoc --fail-if-warnings --from markdown --to html5 --template templates/post.html --output $@ $<

$(META)/%.json: posts/%.md templates/meta.tpl templates/meta.jq
	@mkdir -p $(@D)
	pandoc --fail-if-warnings --from markdown --to plain --template templates/meta.tpl --output $@.raw $<
	jq --arg id $* --from-file templates/meta.jq $@.raw > $@

$(SITE)/data/posts.json: $(POSTS:posts/%.md=$(META)/%.json)
	@mkdir -p $(@D)
	jq --slurp 'sort_by(.date) | reverse' $^ > $@

# Tailwind scans the templates and pages listed in tailwind.config.js.
$(SITE)/output.css: input.css tailwind.config.js templates/post.html $(wildcard *.html) $(POSTS)
	@mkdir -p $(@D)
	tailwindcss --input input.css --output $@ --minify

install: all
	mkdir -p $(PREFIX)
	cp -r $(SITE)/. $(PREFIX)

clean:
	rm -rf build
