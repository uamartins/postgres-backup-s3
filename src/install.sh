#! /bin/sh

set -eux
set -o pipefail

apk update
# a imagem base demora a ser republicada; os pacotes dela já têm correção no repositório
apk upgrade

# install pg_dump/pg_restore do major pedido (PG_MAJOR). Versionado de propósito:
# o client precisa ser >= a versão do servidor, e a tag da imagem deve refletir a
# versão real. PG_MAJOR vazio cai no pacote default do Alpine (compat retroativa).
apk add "postgresql${PG_MAJOR}-client"

# install gpg
apk add gnupg

# install python and flask for api
apk add python3 py3-flask

apk add aws-cli

# cleanup
rm -rf /var/cache/apk/*
