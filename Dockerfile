FROM alpine:3.22
LABEL maintainer="welante GmbH <it@welante.ch>"

# run time

# corresponds to userId
ARG GRIDSCALE_UUID
ENV GRIDSCALE_UUID=$GRIDSCALE_UUID
# corresponds to token
ARG GRIDSCALE_TOKEN
ENV GRIDSCALE_TOKEN=$GRIDSCALE_TOKEN
# corresponds to url
ARG GRIDSCALE_URL
ENV GRIDSCALE_URL=$GRIDSCALE_URL

# build time
ARG KUBE_VERSION
ENV KUBE_VERSION=$KUBE_VERSION

ARG GSCLOUD_VERSION
ENV GSCLOUD_VERSION=$GSCLOUD_VERSION

ARG HELM_VERSION=3.22.2
ARG HELM_SHA256=ceb5ab7ba9f8e973a79c23fe68b5932dbf4f943cb2de0679aaf54e68794a9ffd

RUN apk add --no-cache ca-certificates openssl bash \
  && apk add --no-cache -t deps curl unzip tar

# install kubectl
RUN curl -fsSL "https://dl.k8s.io/release/v${KUBE_VERSION}/bin/linux/amd64/kubectl" -o /usr/local/bin/kubectl \
  && chmod +x /usr/local/bin/kubectl

# install helm
RUN curl -fsSL -o /tmp/helm.tgz "https://get.helm.sh/helm-v${HELM_VERSION}-linux-amd64.tar.gz" \
  && echo "${HELM_SHA256}  /tmp/helm.tgz" | sha256sum -c - \
  && tar -xzf /tmp/helm.tgz -C /tmp \
  && mv /tmp/linux-amd64/helm /usr/local/bin/helm \
  && chmod +x /usr/local/bin/helm \
  && rm -rf /tmp/helm.tgz /tmp/linux-amd64

RUN curl -fsSL "https://github.com/gridscale/gscloud/releases/download/v${GSCLOUD_VERSION}/gscloud_${GSCLOUD_VERSION}_linux_amd64.zip" -o /tmp/gscloud.zip \
  && unzip /tmp/gscloud.zip -d /tmp/ \
  && mv /tmp/gscloud /usr/local/bin/gscloud \
  && chmod +x /usr/local/bin/gscloud \
  && rm /tmp/gscloud.zip \
  && apk del --purge deps

ADD config.yaml /root/.config/gridscale/config.yaml

WORKDIR /root
