# pipelines-gscloud

gscloud is a command-line tool that lets you manage your virtual infrastructure on [gridscale.io](https://gridscale.io).

gscloud is written in Go, so everything you need is just the gscloud binary.

This repository creates an image with preset config for gscloud to use with environment variables.

## Installation

### Build the image

set desired version
`docker build -t pipelines-gscloud --build-arg="KUBE_VERSION=1.36.8" --build-arg="GSCLOUD_VERSION=0.14.0" .`

### Run the image
```
docker run --rm -it \
 -e GRIDSCALE_UUID=XXX \
 -e GRIDSCALE_TOKEN=XXX \
 -e GRIDSCALE_URL=https://api.gridscale.io \
 bitbucket-gscloud /bin/bash
```

optionally you can set GRIDSCALE_PROJECT

### Publish the image to docker.hub
```
docker build -t welante/pipelines-gscloud:v0.13.3 --build-arg="KUBE_VERSION=1.36.8" --build-arg="GSCLOUD_VERSION=0.14.0" .
docker tag welante/pipelines-gscloud:v0.13.3 welante/pipelines-gscloud:latest
docker push welante/pipelines-gscloud:v0.13.3
docker push welante/pipelines-gscloud:latest
```

## Versions

### v0.13.3 ###
pin Helm v3.22.2 (`golang.org/x/crypto` v0.57.0) and Alpine 3.22
kubectl 1.36.8
gscloud 0.14.0

### v0.13.2 ###
fixed gscloud kubeconfig returned invalid yaml

### v0.13.1 ###
added helm

### v0.13.0 ###
first version with kubectl
