CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5124-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5124 demo
grafico:
	./bin/ara5124 grafico assets/grafico.svg
serve:
	./bin/ara5124 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5124 demo
	./bin/ara5124 grafico /tmp/ara5124-grafico.svg
	diff assets/grafico.svg /tmp/ara5124-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5124-bin
clean:
	rm -f bin/ara5124-bin
