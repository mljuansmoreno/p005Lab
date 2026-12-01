# Entrega final de integración continua

La revisión partió de `47c343db667bbc61e941b7150ccc4e7d1a92ebd2`, punta de `main` en GitHub el 30 de noviembre de 2026. El checkout limpio estaba en `98e0f480d5abd699737fbb60231f057b6e9386d0` y avanzó por fast-forward sobre 525 commits publicados antes de editar.

## Matriz de evaluación

| Criterio | Estado | Cambios y evidencia |
| --- | --- | --- |
| 1. Docker y Jenkins | Demostración histórica verificada. Nueva suite pendiente de comprobar en ejecución. | [Compose](../docker-compose.yml), [Jenkinsfile](../Jenkinsfile), [suite Linux](../guiones/ci/probar_contenedores.sh). Jenkins permanente #29, `1da7197`, Poll SCM, SUCCESS, entregó dos servicios saludables, resultado de R y [JUnit de integración](evidencias-jenkins/build-29/integracion.xml). El [piloto alojado #11101](evidencias-jenkins/build-11101/README.md) ejecutó Checkout, Build, Test y post tras un push en `62a80479ee21b1f9c018ae1f83e42ff65df6ad5c). Jenkins registró SCMTriggerCause, SUCCESS y [JUnit](evidencias-jenkins/build-11101/artifact-salidas-jenkins-ci-reportes-integracion.xml). |
| 2. GitHub Actions | Push e incidente verificados históricamente. Falta observar un pull request con la suite común. | [Workflow](../.github/workflows/verificacion.yaml), [historial de Actions](https://github.com/mljuansmoreno/p005Lab/actions/workflows/verificacion.yaml). El primer candidato construye las dos imágenes y ejecuta CI en push y pull request. El fallo y la recuperación se detallan en incidentes. |
| 3. CircleCI y GHCR | Configuración preparada. Ejecuciones y publicación pendientes. | [Pipeline](../.circleci/config.yml) y [publicación](../guiones/ci/publicar_ghcr.sh). Falta observar un push, un pull request y una ejecución autorizada que produzca los dos digests de GHCR. |
| 4. Comparación | Parcial. Dos mediciones históricas sobre el mismo SHA, con suites distintas. | Consulte la tabla de tiempos y el protocolo de medición en este informe. La comparación equiparada entre los tres proveedores queda pendiente. |
| 5. Versiones | Hitos identificados. | [Changelog](../CHANGELOG.md) y [etiquetas públicas](https://github.com/mljuansmoreno/p005Lab/tags). |
| 6. Incidentes | Cinco incidentes históricos documentados con fallo y recuperación. | Consulte el registro de abajo y el [anexo Jenkins](evidencias-jenkins/README.md). |
| 7. Aportes y opiniones | Autor y aportes identificados. Confirmación de opiniones pendiente. | Juan Sebastián Moreno Díaz figura en la [portada](../README.md). Implementó la demo Compose y la integración de Jenkins. [Integración de los contenedores](https://github.com/mljuansmoreno/p005Lab/commit/871bba36cab1f74e48b0b9b7e2e6ee41b3a3db5c) · [Pipeline Jenkins inicial](https://github.com/mljuansmoreno/p005Lab/commit/41245aa728960f9ca024508b035fe28b5d8a8420). |

## Retroalimentación y autoría

| Fuente revisada | Hallazgo | Estado |
| --- | --- | --- |
| [Rama de la Entrega 1](https://github.com/mljuansmoreno/p005Lab/tree/entrega/ruta-estadistica-compose) y [requisitos de semana 3 recogidos en semana 5](entrega_semana5.md) | Se documenta la comunicación de dos servicios. | La suite común reutiliza la comprobación del cálculo web con R. Falta la devolución docente de la Entrega 1. |
| [Rúbrica de Jenkins](../Verificacion_Rubrica.md) y [anexo de la Entrega 2](evidencias-jenkins/README.md) | El proyecto documenta observaciones operativas sobre el escaneo, el arranque, los reportes y la limpieza. | La suite común conserva el escaneo de las dos imágenes, agrega las regresiones de Compose al Test de Jenkins y registra JUnit. Falta la devolución docente de la Entrega 2. |
| John Olarte, comunicado del Escenario 5 «Así se califica la Entrega proyecto 2 de Integración Continua (Jenkins)», copia local `entrega 2.txt` | El docente pide pipeline declarativo con Checkout, Build, Test y post, disparador automático, dos imágenes, pruebas con resultado vinculante y evidencia que incluya etapas, consola e historial. | Requisitos trazados al [Jenkinsfile](../Jenkinsfile), al [sondeo](evidencias-jenkins/poll-scm.txt) y al [anexo](evidencias-jenkins/README.md). La suite compartida conserva estos requisitos y añade las regresiones Compose al informe JUnit. |

La búsqueda en los issues públicos y el historial local no encontró devoluciones atribuibles al docente. El historial muestra variantes del mismo autor de Git y la portada identifica a Juan Sebastián Moreno Díaz como autor. Queda por confirmar con él su opinión y motivo sobre cada herramienta y si hubo otros integrantes.

## Incidentes y recuperación

| Síntoma y entorno | Causa verificada | Solución y prevención | Fallo y recuperación |
| --- | --- | --- | --- |
| El escáner no pudo resolver el identificador de imagen en Jenkins permanente. | El ID devuelto por Compose no se comparaba en su forma canónica. | Normalizar con Docker y verificar el ID antes de aceptar los informes. | Manual #8 en `d51e911`, FAILURE, y Poll SCM #9 en `911f2cb`, SUCCESS. [Fallo](evidencias-jenkins/build-8/consola.txt) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/911f2cb) · [Recuperación](evidencias-jenkins/build-9/consola.txt). |
| Jenkins permanente en WSL2 agotó el plazo de escaneo del motor. | El JUnit y la consola identifican un vencimiento en la fase del motor. La base usada en la recuperación tenía la misma fecha. | Repetir con la política vigente, registrar tiempo por fase y conservar un plazo acotado. | Poll SCM #20 en `9dde39d`, FAILURE, y #21 en `5ae9ff3`, SUCCESS. [Fallo](evidencias-jenkins/build-20/integracion.xml) · [Recuperación](evidencias-jenkins/build-21/seguridad-motor.json) · [Diagnóstico](operacion_jenkins.md). |
| Actions Windows rechazó identificadores nuevos de pruebas numéricas tras pasar 148 comprobaciones. | Dos abreviaturas activaron el control del glosario. | Ampliar las abreviaturas y ejecutar el control de nombres antes de enviar cambios. | Push fallido `b86984dfdb50222390df39e9e5fb744728b874bb`, corregido por `b96d7fc969cf7a3118810b4c1357940510988bf2`, push exitoso. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45226341693) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/b96d7fc) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45228160699). |
| La prueba de puerto del motor falló en Docker Engine Linux. | Engine devolvió un diccionario vacío para los puertos sin publicación. Docker Desktop había devuelto valores nulos. | Exigir puerto interno, ausencia de enlaces al host y verificar `docker port`. | Push fallido `3ce44d627d7dbaa610d30442aa9d6f443ed5fffb`, corrección `3c0b9a4`, push exitoso `1e7d92f58a2ac7ac74061ead8448dc5c77c315a9` con 24 pruebas Compose. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45229896192) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/3c0b9a4) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45231440353). |
| Actions Windows rechazó la documentación de la entrega. | La consola registró dos enlaces al PDF retirado. Tras retirar las referencias, el verificador todavía confundía el prefijo de «Todos» con un marcador de borrador. | Retirar los enlaces obsoletos, delimitar los marcadores como palabras completas y ejecutar `verificar_documentacion.ps1`. | Push fallido `03edc5ad0d3b2b7f50e5ad8b7e7308fe3034d44b`, cambios `071de7f`, `d27b55b` y `98e0f48`, push exitoso `98e0f480d5abd699737fbb60231f057b6e9386d0`. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45318939053/job/138192455720) · [Estado de entrega](https://github.com/mljuansmoreno/p005Lab/commit/071de7f) · [Evidencias Compose](https://github.com/mljuansmoreno/p005Lab/commit/d27b55b) · [Corrección final](https://github.com/mljuansmoreno/p005Lab/commit/98e0f48) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45328962566). |

La autoprueba de Jenkins #3 y #4 confirma el comportamiento de CI ante un fallo controlado. [Fichas y causa](evidencias-jenkins/README.md).

## Comparación de ejecución y operación

El push de `2e49ce856e6b4f8ae5cb1428e30c96e7912099a1` permite un cotejo histórico de una ejecución por entorno. Los tiempos de trabajo en Actions son `completed_at − started_at` y su cola es `started_at − created_at`, de acuerdo con el API de jobs. Jenkins Stage View mide la cola interna del controlador. Los alcances y condiciones de caché difieren en esta muestra.

| Entorno y evento | Muestras | Cola de trabajo | Duración de trabajo y de pipeline | Suite y caché |
| --- | --- | --- | --- | --- |
| Actions, Ubuntu 24.04, push | 1 | 2 s | Docker 163 s, workflow total 184 s | Suite histórica de Docker Linux. Compose permitía caché. [Ejecución](https://github.com/mljuansmoreno/p005Lab/actions/runs/45112403610/job/137487482851). |
| Jenkins #11901 alojado en Actions, push y sondeo interno SCM | 1 | 3 s en Actions, 4 ms internos | Job anfitrión 275 s, workflow 279 s, Jenkins 175,923 s | Suite Jenkins de la entrega 2. Caché permitida. Las capturas y el arranque del controlador forman parte del tiempo anfitrión. [Ejecución y anexo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45112403626/job/137487482646). |
| CircleCI Cloud, VM Ubuntu 24.04 | 0 | Pendiente | Pendiente | El pipeline declara VM x86, sin caché de capas. |

Para comparar, seleccione un push en `main` que aparezca en los tres historiales y confirme que los tres reportes declaran el mismo SHA. Ejecute al menos tres muestras por entorno con la suite común y Jenkins con `RUTA_CI_SIN_CACHE=true`. Registre fecha, enlace, cola y duración en segundos, arquitectura, versiones de Docker y Compose, estado de caché de herramientas y capas, conclusión y huellas de los reportes. Mida la espera de aprobación de publicación por separado. Compare medianas solo para las ejecuciones con el mismo alcance.

| Servicio | Configuración y mantenimiento | Costo estimado al 30 de noviembre de 2026 |
| --- | --- | --- |
| Jenkins | Instalar controlador, plugins y agente Linux. Mantener imágenes, volumen, credenciales y sondeo SCM. | Licencia MIT, 0 USD por licencia. Infraestructura y operación dependen de las horas del agente, almacenamiento, alojamiento y trabajo de administración. Sin factura disponible. [Licencia](https://www.jenkins.io/license/). |
| GitHub Actions | Workflow versionado junto al código, disparadores nativos y runners gestionados Linux y Windows. Mantener acciones fijadas y revisar cambios del runner. | 0 USD/min de cómputo para repositorio público con runners estándar. Sin factura observada. [Facturación](https://docs.github.com/en/billing/concepts/product-billing/github-actions). |
| CircleCI Cloud | Conectar GitHub App y configurar push y pull request. Mantener la VM fijada, el contexto restringido y, para publicar, los permisos de GHCR. | Free a 0 USD/mes con 30.000 créditos incluidos según la tabla general. Performance desde 15 USD/mes antes de impuestos. Una VM x86 medium consume 10 créditos/min en la tabla estándar y 18 en Gen 2. Una corrida hipotética de 5 min consumiría 50 o 90 créditos, según la clase facturada. Sin plan efectivo o factura del proyecto verificados. [Planes](https://circleci.com/pricing/) · [Tarifas](https://circleci.com/pricing/price-list/). |

La recomendación provisional del informe es usar GitHub Actions como CI primaria de Ruta Estadística. Ya tiene historial público, cubre Windows y Docker Linux y la tarifa publicada para los runners estándar de este repositorio es cero. Queda por medir CircleCI en el proyecto y por establecer el costo real de operar el controlador y el agente de Jenkins.

## Reproducción

En Linux amd64 con Docker, Compose, Python 3, Bash, jq y OpenSSL, desde un checkout limpio de la revisión que se va a evaluar:

```bash
git rev-parse HEAD
python3 guiones/ci/ejecutar.py preparar
python3 guiones/ci/ejecutar.py secretos
python3 guiones/ci/ejecutar.py construir --sin-cache
bash guiones/ci/probar_contenedores.sh
python3 guiones/ci/ejecutar.py limpiar-build
python3 guiones/ci/ejecutar.py finalizar
```

Ante un fallo de construcción o pruebas, ejecute igualmente la limpieza y finalización. Consulte `salidas/jenkins-ci/00-entorno.json` para SHA, disparador e IDs OCI, `05-calculo.txt` para las seis filas y la media de 25/6, y `reportes/` para JUnit. El [build #29](evidencias-jenkins/build-29/05-calculo.txt) conserva un resultado previo.

Configure en CircleCI GitHub App un disparador **All pushes** y otro de pull requests para apertura y reapertura. Use los eventos de sincronización si se requiere una corrida de PR adicional a la de push. La publicación usa una ejecución API con fuente de configuración y checkout en `main`, parámetro `publicar=true`, aprobación del job `autorizar` y contexto restringido `ruta-estadistica-ghcr`. Limite el contexto al proyecto y aplique la expresión de abajo. Guarde `GHCR_USUARIO` y `GHCR_TOKEN` en el contexto. El pipeline recompila, aprueba la suite y valida que el registro sirva ambos digests. Los archivos `ci/ghcr-aplicacion.json` y `ci/ghcr-motor.json` identifican las imágenes publicadas. [Disparadores GitHub App](https://circleci.com/docs/guides/orchestrate/github-trigger-event-options/) · [API de ejecución](https://circleci.com/docs/guides/orchestrate/triggers-overview/) · [Restricciones del contexto](https://circleci.com/docs/guides/security/contexts/).

```text
pipeline.git.branch == "main"
and pipeline.config.ref == "refs/heads/main"
and pipeline.config.repository.name == "mljuansmoreno/p005Lab"
and pipeline.event.name == "api"
and not job.ssh.enabled
```

Para consultar las etiquetas desde GitHub:

```bash
git ls-remote --tags origin 'refs/tags/v0.*' 'refs/tags/rubrica-jenkins-155-baed0fb'
```
