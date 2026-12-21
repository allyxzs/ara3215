CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3215-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3215 demo
grafico:
	./bin/ara3215 grafico assets/grafico.svg
serve:
	./bin/ara3215 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3215 demo
	./bin/ara3215 grafico /tmp/ara3215-grafico.svg
	diff assets/grafico.svg /tmp/ara3215-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3215-bin
clean:
	rm -f bin/ara3215-bin
