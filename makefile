APP_NAME=minha_api
IMAGE_NAME=minha_api

build:
	docker build -t $(IMAGE_NAME) .

run:
	docker run --rm -p 3000:3000 $(IMAGE_NAME)

shell:
	docker run -it --entrypoint bash $(IMAGE_NAME)

logs:
	docker logs -f $(APP_NAME)

clean:
	docker rmi $(IMAGE_NAME) || true
