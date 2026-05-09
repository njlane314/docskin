.PHONY: build clean preview status

VERSION := v1
CSS := src/style.css src/tokens.css src/base.css src/components.css src/utilities.css

build:
	mkdir -p $(VERSION) latest
	cp $(CSS) $(VERSION)/
	cp $(CSS) latest/

clean:
	rm -rf $(VERSION) latest

preview: build
	python3 -m http.server 8000

status:
	@printf 'docskin %s\n' "$$(cat VERSION)"
	@find src -maxdepth 1 -name '*.css' -print | sort
