#!/usr/bin/env bash
set -e

export BUILD_NUMBER="$APPVEYOR_BUILD_NUMBER"
export BUILD_URL="$APPVEYOR_URL/project/$APPVEYOR_ACCOUNT_NAME/$APPVEYOR_PROJECT_SLUG/builds/$APPVEYOR_BUILD_ID"
export RUTA_CI_ORIGEN="https://github.com/$APPVEYOR_REPO_NAME"
export RUTA_CI_RAMA="${APPVEYOR_PULL_REQUEST_HEAD_REPO_BRANCH:-$APPVEYOR_REPO_BRANCH}"
export RUTA_CI_CAUSA=push
if [[ -n "${APPVEYOR_PULL_REQUEST_NUMBER:-}" ]]; then
  RUTA_CI_CAUSA=pull_request
elif [[ "${APPVEYOR_FORCED_BUILD,,}" == true ]]; then
  RUTA_CI_CAUSA=manual
fi

finalizar() {
  local estado=$? limpieza=0 evidencia=0
  if test -f salidas/jenkins-ci/00-entorno.json; then
    python3 guiones/ci/ejecutar.py limpiar-build || limpieza=$?
    python3 guiones/ci/ejecutar.py finalizar || evidencia=$?
  fi
  if (( estado != 0 )); then exit "$estado"; fi
  if (( limpieza != 0 )); then exit "$limpieza"; fi
  exit "$evidencia"
}
trap finalizar EXIT

python3 guiones/ci/ejecutar.py preparar
python3 guiones/ci/ejecutar.py secretos
python3 guiones/ci/ejecutar.py construir --sin-cache
bash guiones/ci/probar_contenedores.sh
