# Entrega final de integración continua

La revisión partió de `47c343db667bbc61e941b7150ccc4e7d1a92ebd2`, punta de `main` en GitHub el 30 de noviembre de 2026. El checkout limpio estaba en `98e0f480d5abd699737fbb60231f057b6e9386d0` y avanzó por fast-forward sobre 525 commits publicados antes de editar.

## Matriz de evaluación

| Criterio | Estado | Cambios y evidencia |
| --- | --- | --- |
| 1. Docker y Jenkins | Construcción y pruebas verificadas con disparo automático en `main`. | Jenkins #15801 registró `SCMTriggerCause`, las cuatro etapas exitosas y cinco reportes JUnit sobre `acf17ca`. La aplicación recibió del motor R seis filas y una media de `25/6`. [Compose](../docker-compose.yml) · [Jenkinsfile](../Jenkinsfile) · [Ejecución #15801](https://github.com/mljuansmoreno/p005Lab/actions/runs/47937716935) · [Anexo](https://github.com/mljuansmoreno/p005Lab/actions/runs/47937716935/artifacts/16113930936). |
| 2. AppVeyor Cloud | Plan Open Source activo. Push y pull request verificados con fallo y recuperación. | El push a `main` y la recuperación en el PR #4 construyeron ambas imágenes y registraron cinco JUnit, con 186 pruebas aprobadas y una omitida por ejecución. La aserción controlada del PR devolvió `false` y salió con código 1 antes de la corrección. [Configuración](../appveyor.yml) · [Push](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245091) · [Fallo](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245179) · [Corrección](https://github.com/mljuansmoreno/p005Lab/commit/d3f549b91ab207debc57652577406009730cee57) · [Recuperación](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245269). |
| 3. CircleCI y GHCR | Push a `main` y pull request verificados. Publicación pendiente. | El push a `main` en `acf17ca` y el pull request en `5ee2765` registraron 186 pruebas aprobadas y una omitida, con cinco reportes JUnit por job. [Push a main](https://app.circleci.com/jobs/circleci/70bc375c-dac2-4114-b0c4-f6beef5d6c1a/0af4a014-3d4a-414e-8c5a-2a3d8a88960e/4) · [Pull request](https://app.circleci.com/jobs/circleci/70bc375c-dac2-4114-b0c4-f6beef5d6c1a/0af4a014-3d4a-414e-8c5a-2a3d8a88960e/2) · [Pipeline](../.circleci/config.yml). |
| 4. Comparación | Los tres proveedores medidos en el mismo push a `main`. | La comparación registra la suite, los tiempos, el alcance de cada medición, la configuración y los planes de los servicios. |
| 5. Versiones | Hitos identificados. | [Changelog](../CHANGELOG.md) y [etiquetas públicas](https://github.com/mljuansmoreno/p005Lab/tags). |
| 6. Incidentes | Cinco incidentes históricos documentados con fallo y recuperación. | Consulte el registro de abajo y el [anexo Jenkins](evidencias-jenkins/README.md). |
| 7. Aportes y opiniones | Trabajo individual y opiniones recogidas. | Juan Sebastián Moreno Díaz figura en la [portada](../README.md). Sus commits trazan la demo Compose y la integración de Jenkins. [Integración de los contenedores](https://github.com/mljuansmoreno/p005Lab/commit/871bba36cab1f74e48b0b9b7e2e6ee41b3a3db5c) · [Pipeline Jenkins inicial](https://github.com/mljuansmoreno/p005Lab/commit/41245aa728960f9ca024508b035fe28b5d8a8420) · [Experiencia del autor](#mi-experiencia-con-las-herramientas). |

## Retroalimentación y autoría

| Fuente revisada | Hallazgo | Estado |
| --- | --- | --- |
| [Rama de la Entrega 1](https://github.com/mljuansmoreno/p005Lab/tree/entrega/ruta-estadistica-compose) y [requisitos de semana 3 recogidos en semana 5](entrega_semana5.md) | Se documenta la comunicación de dos servicios. | La suite común reutiliza la comprobación del cálculo web con R. Falta la devolución docente de la Entrega 1. |
| [Rúbrica de Jenkins](../Verificacion_Rubrica.md) y [anexo de la Entrega 2](evidencias-jenkins/README.md) | El proyecto documenta observaciones operativas sobre el escaneo, el arranque, los reportes y la limpieza. | La suite común conserva el escaneo de las dos imágenes, agrega las regresiones de Compose al Test de Jenkins y registra JUnit. Falta la devolución docente de la Entrega 2. |
| John Olarte, comunicado del Escenario 5 «Así se califica la Entrega proyecto 2 de Integración Continua (Jenkins)», copia local `entrega 2.txt` | El docente pide pipeline declarativo con Checkout, Build, Test y post, disparador automático, dos imágenes, pruebas con resultado vinculante y evidencia que incluya etapas, consola e historial. | Requisitos trazados al [Jenkinsfile](../Jenkinsfile), al [sondeo](evidencias-jenkins/poll-scm.txt) y al [anexo](evidencias-jenkins/README.md). La suite compartida conserva estos requisitos y añade las regresiones Compose al informe JUnit. |

La búsqueda en los issues públicos y el historial local no encontró devoluciones atribuibles al docente. Juan Sebastián Moreno Díaz confirmó que la entrega fue individual.

### Mi experiencia con las herramientas

Este proyecto me confirmó que automatizar las comprobaciones ayuda a multiplicar la productividad. En los tres servicios pude repetir la misma prueba de punta a punta y comprobar que la aplicación consultaba al motor R y devolvía seis filas, con una media de `25/6`.

- **Jenkins.** Me resultó útil porque pude controlar el agente Linux y repetir las pruebas con Docker. También pude revisar en qué etapa quedaba cualquier problema, desde la construcción de las imágenes hasta las pruebas.
- **AppVeyor.** Me sirvió para comprobar qué pasa cuando una prueba falla en un pull request. Primero esperaba siete filas y el caso de prueba tenía seis. Después de retirar esa comprobación deliberadamente incorrecta, pude ver en el mismo pull request que la suite volvía a pasar.
- **CircleCI.** Lo usaría para las comprobaciones del día a día. En el plan gratuito pude ejecutar la suite al subir cambios y al abrir un pull request. Los reportes JUnit quedaron disponibles para revisar qué pruebas pasaron y cuál se omitió.

## Incidentes y recuperación

| Síntoma y entorno | Causa verificada | Solución y prevención | Fallo y recuperación |
| --- | --- | --- | --- |
| El escáner no pudo resolver el identificador de imagen en Jenkins permanente. | El ID devuelto por Compose no se comparaba en su forma canónica. | Normalizar con Docker y verificar el ID antes de aceptar los informes. | Manual #8 en `d51e911`, FAILURE, y Poll SCM #9 en `911f2cb`, SUCCESS. [Fallo](evidencias-jenkins/build-8/consola.txt) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/911f2cb) · [Recuperación](evidencias-jenkins/build-9/consola.txt). |
| Jenkins permanente en WSL2 agotó el plazo de escaneo del motor. | El JUnit y la consola identifican un vencimiento en la fase del motor. La base usada en la recuperación tenía la misma fecha. | Repetir con la política vigente, registrar tiempo por fase y conservar un plazo acotado. | Poll SCM #20 en `9dde39d`, FAILURE, y #21 en `5ae9ff3`, SUCCESS. [Fallo](evidencias-jenkins/build-20/integracion.xml) · [Recuperación](evidencias-jenkins/build-21/seguridad-motor.json) · [Diagnóstico](operacion_jenkins.md). |
| Actions Windows rechazó identificadores nuevos de pruebas numéricas tras pasar 148 comprobaciones. | Dos abreviaturas activaron el control del glosario. | Ampliar las abreviaturas y ejecutar el control de nombres antes de enviar cambios. | Push fallido `b86984dfdb50222390df39e9e5fb744728b874bb`, corregido por `b96d7fc969cf7a3118810b4c1357940510988bf2`, push exitoso. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45226341693) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/b96d7fc) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45228160699). |
| La prueba de puerto del motor falló en Docker Engine Linux. | Engine devolvió un diccionario vacío para los puertos sin publicación. Docker Desktop había devuelto valores nulos. | Exigir puerto interno, ausencia de enlaces al host y verificar `docker port`. | Push fallido `3ce44d627d7dbaa610d30442aa9d6f443ed5fffb`, corrección `3c0b9a4`, push exitoso `1e7d92f58a2ac7ac74061ead8448dc5c77c315a9` con 24 pruebas Compose. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45229896192) · [Cambio](https://github.com/mljuansmoreno/p005Lab/commit/3c0b9a4) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45231440353). |
| Actions Windows rechazó la documentación de la entrega. | La consola registró dos enlaces al PDF retirado. Tras retirar las referencias, el verificador todavía confundía el prefijo de «Todos» con un marcador de borrador. | Retirar los enlaces obsoletos, delimitar los marcadores como palabras completas y ejecutar `verificar_documentacion.ps1`. | Push fallido `03edc5ad0d3b2b7f50e5ad8b7e7308fe3034d44b`, cambios `071de7f`, `d27b55b` y `98e0f48`, push exitoso `98e0f480d5abd699737fbb60231f057b6e9386d0`. [Fallo](https://github.com/mljuansmoreno/p005Lab/actions/runs/45318939053/job/138192455720) · [Estado de entrega](https://github.com/mljuansmoreno/p005Lab/commit/071de7f) · [Evidencias Compose](https://github.com/mljuansmoreno/p005Lab/commit/d27b55b) · [Corrección final](https://github.com/mljuansmoreno/p005Lab/commit/98e0f48) · [Recuperación](https://github.com/mljuansmoreno/p005Lab/actions/runs/45328962566). |

La autoprueba de Jenkins #3 y #4 confirma el comportamiento de CI ante un fallo controlado. [Fichas y causa](evidencias-jenkins/README.md).

La primera prueba controlada de AppVeyor incluyó una aserción sobre el número de filas después de la suite. El build quedó verde y su artefacto registró seis filas. La consola omitió el resultado de la aserción. La reproducción local mostró que un proceso hijo puede consumir las líneas pendientes si Bash recibe el script por su entrada estándar. La configuración ahora invoca [un script desde archivo](../guiones/ci/ejecutar_appveyor.sh). En el PR #4 se ejecutó una aserción independiente que esperaba siete filas para una entrada de seis. AppVeyor registró `false` y terminó con código 1 en `0.3.0.4`. El commit `d3f549b` retiró la aserción y `0.3.0.5` aprobó la suite completa sobre la fusión de prueba `d94040f`. [Primer intento](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245142) · [Fallo controlado](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245179) · [Corrección](https://github.com/mljuansmoreno/p005Lab/commit/d3f549b91ab207debc57652577406009730cee57) · [Recuperación](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245269).

## Comparación de ejecución y operación

El push de `e9cdc2d5dfad180db833ffa19199281bdb9280cc` a `main` ejecutó la suite compartida en los tres proveedores. Los cinco JUnit de cada servicio suman 186 pruebas aprobadas, una omitida y cero fallos o errores. Cada reporte del cálculo contiene seis filas y la media `25/6`.

| Servicio | Cola | Duración | Entorno |
| --- | --- | --- | --- |
| Jenkins #16101, mediante sondeo SCM | 0,019 s internos | 224,714 s internos y 283 s del job anfitrión | Docker 28.0.4, Compose 2.38.2, Python 3.12.3. Caché de capas permitida. [Anexo](https://github.com/mljuansmoreno/p005Lab/actions/runs/47946474235/artifacts/16116776524). |
| AppVeyor Cloud `0.3.0.1` | 20,969 s desde la creación del build | 406,819 s de build | Docker 29.5.1, Compose 5.1.3, Python 3.14.5. Compilación sin caché de capas. [Build](https://ci.appveyor.com/project/mljuansmoreno/p005lab/builds/55245091). |
| CircleCI Cloud #7 | 2,355 s desde la creación del pipeline | 331,514 s de job | Docker 29.4.2, Compose 5.1.3, Python 3.14.4. Compilación sin caché de capas. [Job](https://app.circleci.com/jobs/circleci/70bc375c-dac2-4114-b0c4-f6beef5d6c1a/0af4a014-3d4a-414e-8c5a-2a3d8a88960e/7). |

Todos los agentes eran Linux x86_64. La duración del job anfitrión de Jenkins incluye preparar el controlador y conservar la evidencia. Las colas se midieron en puntos distintos y la política de caché varió entre Jenkins y los servicios gestionados. Esta muestra describe el push observado.

El push de `acf17ca7cf887457ebd20ed60fe2e38d6ec12ba4` a `main` disparó Jenkins #15801 y CircleCI #4. Los cinco JUnit de cada servicio suman 186 aprobadas, una omitida y cero errores o fallos. Los dos reportes del cálculo contienen seis filas y la media `25/6`. Jenkins midió 237,015 s de pipeline interno y 0,005 s de cola interna. Su job anfitrión duró 316 s. CircleCI midió 338,041 s de job. Las versiones de Docker, Compose y Python fueron 28.0.4, 2.38.2 y 3.12.3 en Jenkins, y 29.4.2, 5.1.3 y 3.14.4 en CircleCI. Jenkins permitió caché de capas y CircleCI construyó sin ella. [Anexo Jenkins](https://github.com/mljuansmoreno/p005Lab/actions/runs/47937716935/artifacts/16113930936) · [Job CircleCI](https://app.circleci.com/jobs/circleci/70bc375c-dac2-4114-b0c4-f6beef5d6c1a/0af4a014-3d4a-414e-8c5a-2a3d8a88960e/4).

Para repetir la comparación, use el mismo SHA y la suite común sin caché de capas en los tres servicios. Registre enlace, evento, cola, duración y versiones de Docker y Compose. Mida la espera de aprobación de publicación por separado.

| Servicio | Configuración y mantenimiento | Modelo de costo |
| --- | --- | --- |
| Jenkins | Instalar controlador, plugins y agente Linux. Mantener imágenes, volumen, credenciales y sondeo SCM. | Licencia MIT, 0 USD por licencia. Infraestructura y operación dependen de las horas del agente, almacenamiento, alojamiento y trabajo de administración. Sin factura disponible. [Licencia](https://www.jenkins.io/license/). |
| AppVeyor Cloud | Conectar GitHub y conservar activos ambos disparadores. `appveyor.yml` habilita Docker en Ubuntu 24.04 y guarda los reportes. | La cuenta confirmó la suscripción Open Source (GitHub) activa. El plan cuesta 0 USD para proyectos públicos y admite un job a la vez. [Planes](https://www.appveyor.com/pricing/) · [Configuración](https://www.appveyor.com/docs/build-configuration/). |
| CircleCI Cloud | Conectar GitHub App y configurar push y pull request. Mantener la VM fijada, el contexto restringido y, para publicar, los permisos de GHCR. | El panel de Ruta Estadística confirmó el plan Free y mostró 336 de 30.000 créditos usados entre el 1 y el 7 de diciembre de 2026. Ese total corresponde a la organización. La tarifa publicada de una VM x86 medium es de 10 créditos/min en la tabla estándar y 18 en Gen 2. [Créditos](https://circleci.com/docs/guides/plans-pricing/credits/) · [Tarifas](https://circleci.com/pricing/price-list/). |

La recomendación para Ruta Estadística es CircleCI para la verificación cotidiana. Conserva JUnit en el job, cubre push y pull request en el plan Free y su ejecución medida fue más corta que la de AppVeyor en la revisión comparada. AppVeyor aporta una comprobación alojada independiente. Jenkins permite controlar el agente y el entorno Docker y reproducir la integración localmente.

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

Conecte `mljuansmoreno/p005Lab` en AppVeyor con el plan Open Source y confirme que los eventos de push y pull request estén habilitados. Tras un push y una apertura o actualización del pull request, confirme el evento y la revisión en la consola y en el artefacto `evidencia-contenedores`. Para el fallo y su corrección, registre los dos builds, la causa y el commit correctivo. [Activación](https://www.appveyor.com/docs/) · [Disparadores](https://www.appveyor.com/docs/build-configuration/).

Travis recibió los eventos de prueba y rechazó las solicitudes antes de crear builds debido al plan de la cuenta. La condición `if: 'false'` en el archivo histórico de configuración desactiva su ejecución para esta entrega. [Solicitudes de Travis](https://api.travis-ci.com/repo/31070948/requests) · [Condiciones](https://docs.travis-ci.com/user/conditions-v1/).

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
