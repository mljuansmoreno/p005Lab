# Historial de versiones

Las etiquetas SemVer identifican las revisiones que contienen los cambios descritos. Los hitos históricos se eligieron a partir del historial y de los informes de entrega.

## v0.3.0 · Entrega final de integración continua

El informe incorpora la experiencia del autor con Jenkins, AppVeyor y CircleCI y reúne la evidencia de los siete criterios de la entrega.

## v0.3.0-rc.4 · Entrega con AppVeyor y CircleCI

AppVeyor Cloud adopta la suite de las dos imágenes en su plan Open Source. CircleCI verifica los mismos contenedores en el plan Free. Travis queda desactivado y el informe incorpora la comparación con Jenkins sobre el mismo push a `main`.

## v0.3.0-rc.3 · Integración con Travis CI

Se incorpora Travis CI con la misma construcción y suite de las dos imágenes que usan Jenkins y CircleCI. El informe recoge las mediciones de Jenkins y CircleCI y deja pendientes las ejecuciones verificables en Travis.

## v0.3.0-rc.2 · Corrección de la verificación en GHCR

El publicador consulta cada digest con Docker y elimina su directorio temporal de credenciales al terminar. La comprobación local con un manifiesto OCI público detectó que Buildx escribía datos auxiliares en ese directorio, lo que podía hacer fallar su retirada.

## v0.3.0-rc.1 · Entrega final de integración continua

Candidata a evaluación. Jenkins, GitHub Actions y la configuración de CircleCI usan una suite Linux compartida para las dos imágenes. La publicación propuesta desde CircleCI requiere aprobación y verifica los digests de GHCR. La matriz de entrega registra las comprobaciones, el alcance y los pendientes.

## v0.2.0 · Entrega 2 · Jenkins

Hito `2e49ce856e6b4f8ae5cb1428e30c96e7912099a1`. La entrega histórica de Jenkins documenta el controlador y el agente Linux, el sondeo SCM, las etapas de construcción y pruebas, JUnit y la limpieza de Compose. El [intervalo del cierre](https://github.com/mljuansmoreno/p005Lab/compare/baed0fbf6cbe9ff72fe3ce213811770fdd4f15b6...2e49ce856e6b4f8ae5cb1428e30c96e7912099a1) comprende los 155 commits de esa fase. La etiqueta histórica [rubrica-jenkins-155-baed0fb](https://github.com/mljuansmoreno/p005Lab/tree/rubrica-jenkins-155-baed0fb) apunta al mismo commit. [Informe de semana 5](documentacion/entrega_semana5.md).

## v0.1.0 · Entrega 1 · Docker Compose

Hito `abc71d65a8a4082355e26253a10e5be0649c971d`, punta de la rama publicada `entrega/ruta-estadistica-compose` al iniciar la revisión final. La demo reunió la web y el motor R detrás de la API .NET, con red propia, secreto montado y acceso web por loopback. La integración inicial se incorporó en [871bba3](https://github.com/mljuansmoreno/p005Lab/commit/871bba36cab1f74e48b0b9b7e2e6ee41b3a3db5c). El [intervalo de la rama de entrega](https://github.com/mljuansmoreno/p005Lab/compare/871bba36cab1f74e48b0b9b7e2e6ee41b3a3db5c...abc71d65a8a4082355e26253a10e5be0649c971d) conserva su evolución después de esa integración.
