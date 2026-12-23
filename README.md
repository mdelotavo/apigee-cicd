![Docker Pulls](https://img.shields.io/docker/pulls/darumatic/apigee-cicd)
![Docker Image Size (latest)](https://img.shields.io/docker/image-size/darumatic/apigee-cicd/latest)
![Docker Image Version (by tag)](https://img.shields.io/docker/v/darumatic/apigee-cicd/latest)

# Darumatic Apigee CICD Docker Image

This image runs [apigeecli 0.59.0](https://pypi.org/project/apigeecli/0.59.0/)
on Python 3.13 Alpine. Git is included for plugin management and GnuPG for
encrypted key value maps. Node.js runs apigeelint 2.85.1 for proxy linting and Newman 6.2.3 for Postman collections.

## Build and run locally

```sh
docker build -t apigee-cicd:0.59.0 .
docker run --rm apigee-cicd:0.59.0 apigee --version
docker run --rm apigee-cicd:0.59.0 apigee apis list --help
docker run --rm apigee-cicd:0.59.0 apigeelint --help
docker run --rm apigee-cicd:0.59.0 newman --version
```

Running the image without arguments displays the CLI help. For an
interactive shell, use `docker run --rm -it apigee-cicd:0.59.0 /bin/sh`.

CI jobs that used Bash, git-crypt or git-secret
will need separate steps for those tools. The working directory remains /home/apigee.
