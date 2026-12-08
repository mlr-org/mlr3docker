.PHONY: pull-mlr3book pull-mlr3full pull-mlr3slim pull-mlr3website \
        bash-mlr3book bash-mlr3full bash-mlr3slim bash-mlr3website \
        build-mlr3dev

pull-mlr3book:
	docker pull mlrorg/mlr3-book:latest

pull-mlr3full:
	docker pull mlrorg/mlr3-full:latest

pull-mlr3slim:
	docker pull mlrorg/mlr3-slim:latest

pull-mlr3website:
	docker pull mlrorg/mlr3-website:latest

bash-mlr3book:
	docker run --rm -it mlrorg/mlr3-book:latest bash

bash-mlr3full:
	docker run --rm -it mlrorg/mlr3-full:latest bash

bash-mlr3slim:
	docker run --rm -it mlrorg/mlr3-slim:latest bash

bash-mlr3website:
	docker run --rm -it mlrorg/mlr3-website:latest bash

build-mlr3dev:
	docker build --build-arg CACHE_BUST=$$(date +%s) -t mlrorg/mlr3-dev:latest mlr3dev
