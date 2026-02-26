.PHONY: build test fill tools

SPECFLAGS := -schemas 'src/schemas' \
	-methods 'src/bundle' 

build: tools
	specgen -o refs-openrpc.json $(SPECFLAGS)
	specgen -o openrpc.json -deref $(SPECFLAGS)

tools:
	go install github.com/ethereum/execution-apis/tools/cmd/specgen@latest


