CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6016-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6016 demo
grafico:
	./bin/ara6016 grafico assets/grafico.svg
serve:
	./bin/ara6016 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6016 demo
	./bin/ara6016 grafico /tmp/ara6016-grafico.svg
	diff assets/grafico.svg /tmp/ara6016-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6016-bin
clean:
	rm -f bin/ara6016-bin
