CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4756-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4756 demo
grafico:
	./bin/ara4756 grafico assets/grafico.svg
serve:
	./bin/ara4756 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4756 demo
	./bin/ara4756 grafico /tmp/ara4756-grafico.svg
	diff assets/grafico.svg /tmp/ara4756-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4756-bin
clean:
	rm -f bin/ara4756-bin
