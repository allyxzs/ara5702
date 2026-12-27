CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara5702-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara5702 demo
grafico:
	./bin/ara5702 grafico assets/grafico.svg
serve:
	./bin/ara5702 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara5702 demo
	./bin/ara5702 grafico /tmp/ara5702-grafico.svg
	diff assets/grafico.svg /tmp/ara5702-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara5702-bin
clean:
	rm -f bin/ara5702-bin
