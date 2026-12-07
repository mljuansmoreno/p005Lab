#!/usr/bin/env bash
set -euo pipefail
export PYTHONPATH=aplicacion:guiones
export PYTHONUNBUFFERED=1

reportes=salidas/jenkins-ci/reportes
entorno=salidas/jenkins-ci/00-entorno.json
python3 guiones/ci/probar_junit.py pruebas/ci "$reportes/coordinacion.xml"
RUTA_QA_REPORTES="$reportes" python3 guiones/ci/probar_python.py --suite resiliencia
python3 guiones/ci/ejecutar.py web

proyecto="$(jq -er '.proyecto | select(test("^ruta-ci-[0-9a-f]{16}$"))' "$entorno")"
export RUTA_QA_IMAGEN_APLICACION="${proyecto}-aplicacion"
export RUTA_QA_IMAGEN_MOTOR="${proyecto}-motor"
python3 guiones/ci/probar_junit.py pruebas/contenedores "$reportes/compose.xml"
python3 guiones/ci/ejecutar.py probar-imagenes
