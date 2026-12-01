#!/usr/bin/env bash
set -euo pipefail

test "${CIRCLE_BRANCH:-}" = main
test "${RUTA_CI_CAUSA:-}" = api
revision="$(git rev-parse HEAD)"
test "$revision" = "$CIRCLE_SHA1"
salida=salidas/jenkins-ci
entorno="$salida/00-entorno.json"
test "$(jq -er '.revision' "$entorno")" = "$revision"
test -s "$salida/09-limpieza.txt"
proyecto="$(jq -er '.proyecto' "$entorno")"

directorio_docker="$(mktemp -d)"
readonly directorio_docker
export DOCKER_CONFIG="$directorio_docker"
trap 'docker logout ghcr.io >/dev/null 2>&1 || true; rm -rf -- "${directorio_docker:?}"' EXIT
printf '%s' "${GHCR_TOKEN:?Falta la credencial de GHCR}" |
  docker login ghcr.io --username "${GHCR_USUARIO:?Falta el usuario de GHCR}" --password-stdin
unset GHCR_TOKEN
docker image load -i salidas/imagenes-ci.tar

for servicio in aplicacion motor; do
  local_ref="$proyecto-$servicio"
  id="$(jq -er --arg servicio "$servicio" '.imagenes[$servicio]' "$entorno")"
  test "$(docker image inspect "$local_ref" --format '{{.Id}}')" = "$id"
  test "$(docker image inspect "$local_ref" --format '{{index .Config.Labels "org.opencontainers.image.revision"}}')" = "$revision"
done

for servicio in aplicacion motor; do
  repositorio="ghcr.io/mljuansmoreno/ruta-estadistica-$servicio"
  etiqueta="$repositorio:sha-$revision"
  docker image tag "$proyecto-$servicio" "$etiqueta"
  registro="$(docker image push "$etiqueta")"
  printf '%s\n' "$registro"
  digest="$(sed -nE 's/^.* digest: (sha256:[0-9a-f]{64}) size: [0-9]+$/\1/p' <<< "$registro")"
  [[ "$digest" =~ ^sha256:[0-9a-f]{64}$ ]]
  docker manifest inspect "$repositorio@$digest" >/dev/null
  jq -n --arg sha "$revision" --arg imagen "$repositorio@$digest" --arg etiqueta "$etiqueta" \
    '{revision: $sha, imagen: $imagen, etiqueta: $etiqueta}' > "$salida/ghcr-$servicio.json"
done
