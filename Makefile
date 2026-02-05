.PHONY: build

build:
	docker build -t observability-gitops-project/app:local ./app

test:
	@echo "no tests"
