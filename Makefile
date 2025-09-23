CURRENT_DIR=$(shell pwd)

.PHONY: client-gen
# generate clientset
client-gen:
	client-gen --clientset-name=kubevirt \
		--fake-clientset=false \
		--input-base=kubevirt.io/api \
		--input=core/v1,export/v1alpha1,export/v1beta1,snapshot/v1alpha1,snapshot/v1beta1,instancetype/v1alpha1,instancetype/v1alpha2,instancetype/v1beta1,pool/v1alpha1,migrations/v1alpha1,clone/v1alpha1,clone/v1beta1 \
		--output-dir=$(CURRENT_DIR) \
		--output-pkg=github.com/otterscale/kubevirt-client-go \
		--go-header-file=$(CURRENT_DIR)/boilerplate.go.txt

	client-gen --clientset-name=containerizeddataimporter \
		--fake-clientset=false \
		--input-base=kubevirt.io/containerized-data-importer-api/pkg/apis \
		--input=core/v1beta1,upload/v1beta1 \
		--output-dir=$(CURRENT_DIR) \
		--output-pkg=github.com/otterscale/kubevirt-client-go \
		--go-header-file=$(CURRENT_DIR)/boilerplate.go.txt

.PHONY: help
# show help
help:
	@echo ''
	@echo 'Usage:'
	@echo ' make [target]'
	@echo ''
	@echo 'Targets:'
	@awk '/^[a-zA-Z\-0-9]+:/ { \
	helpMessage = match(lastLine, /^# (.*)/); \
		if (helpMessage) { \
			helpCommand = substr($$1, 0, index($$1, ":")-1); \
			helpMessage = substr(lastLine, RSTART + 2, RLENGTH); \
			printf "\033[36m%-22s\033[0m %s\n", helpCommand,helpMessage; \
		} \
	} \
	{ lastLine = $$0 }' $(MAKEFILE_LIST)

.DEFAULT_GOAL := help