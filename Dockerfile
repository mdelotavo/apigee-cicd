FROM python:3.13-alpine
LABEL maintainer="Matthew Delotavo <matthew@darumatic.com>"

# Git supports plugin repositories. GnuPG supports encrypted KVM files.
RUN apk add --no-cache git gnupg \
 && python -m pip install --no-cache-dir "apigeecli==0.59.0" \
 && python -m pip check \
 && apigee --version

# Keep Node.js for proxy linting and Postman collections. npm is only needed at build time.
RUN apk add --no-cache nodejs \
 && apk add --no-cache --virtual .npm-build npm \
 && npm install --global --no-audit --no-fund apigeelint@2.85.1 newman@6.2.3 \
 && npm cache clean --force \
 && apk del .npm-build \
 && apigeelint --help \
 && newman --version

WORKDIR /home/apigee

CMD ["apigee", "--help"]
