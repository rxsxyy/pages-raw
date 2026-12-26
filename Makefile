PAGEN = pagen
NEOCITIES = neocities
SRC = raw
OUT = build
ASSETS = assets

TITLE ?= untitled
SLUG := $(shell printf '%s' '$(TITLE)' | tr 'A-Z ' 'a-z-' | tr -cd 'a-z0-9-')
POST = $(SRC)/blog/$(shell date +%Y-%m-%d)-$(SLUG).md
EXTRA = $(SRC)/extra/$(SLUG).md

POSTTEMPLATE = "template.md.ignore"
FOOTTEMPLATE = "footer.md.ignore"

PFLAGS = -s "style.css" -S $(SRC)/$(FOOTTEMPLATE) -t "freebuttpics"

.PHONY: all clean deploy serve post extra

all: clean
	mkdir -p $(OUT)
	cp -r $(SRC)/$(ASSETS) $(OUT)/
	@echo "copied assets to $(OUT)"
	$(PAGEN) -r $(SRC)/ $(PFLAGS) -o $(OUT)
	@echo "compiled pages to $(OUT)"

clean:
	rm -rf ./$(OUT)

serve: all
	npx --yes serve $(OUT)

deploy: all
	$(NEOCITIES) push $(OUT)

post:
	@test ! -e $(POST) || { echo "$(POST) already exists"; exit 1; }
	cp $(SRC)/$(POSTTEMPLATE) $(POST)
	@echo "created $(POST)"

extra:
	@test ! -e $(EXTRA) || { echo "$(EXTRA) already exists"; exit 1; }
	cp $(SRC)/$(POSTTEMPLATE) $(EXTRA)
	@echo "created $(EXTRA)"
