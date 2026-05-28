.PHONY: build clean

CONTAINER_RUNTIME := $(shell ./claudeup --container-runtime || echo podman)

build:
	$(CONTAINER_RUNTIME) build --tag claudeup .

clean:
	$(CONTAINER_RUNTIME) rmi claudeup
