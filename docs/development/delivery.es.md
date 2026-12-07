# Entrega de la fundación

[English](delivery.md) · **Español**

El workflow de [Foundation CI](../../.github/workflows/ci.yml) verifica los pull requests y los pushes a `main`. La publicación se controla mediante variables del repositorio; un operador autorizado debe comprobar sus valores actuales. La base técnica desplegada está en https://lion-operations.pages.dev/. No es una demo interactiva de negocio.

## Configurar los destinos

1. Crea un proyecto **Direct Upload** de Cloudflare Pages con `main` como rama de producción. Este plan usa un proyecto para las previews y el frontend de producción.
2. Confirma la base de datos **demo** alojada de Supabase prevista y sus datos de conexión. El runner de GitHub debe poder acceder a ella; usa la conexión del session pooler cuando no se pueda acceder al endpoint directo. Nunca uses una base de datos real de clientes.
3. Añade las siguientes variables y secretos del repositorio en GitHub. No imprimas los valores secretos ni los incluyas en commits.

| Nombre                     | Tipo     | Propósito                                                     |
| -------------------------- | -------- | ------------------------------------------------------------- |
| `CLOUDFLARE_ACCOUNT_ID`    | Variable | Cuenta propietaria del proyecto de Pages                      |
| `CLOUDFLARE_PAGES_PROJECT` | Variable | Nombre del proyecto Direct Upload                             |
| `CLOUDFLARE_PAGES_TOKEN`   | Secreto  | Acceso de edición a Pages en la cuenta designada              |
| `SUPABASE_DEMO_DB_URL`     | Secreto  | URL de conexión de la base de datos demo alojada              |
| `PAGES_PREVIEWS_ENABLED`   | Variable | Habilitar previews de PR de confianza y comentarios de estado |
| `MAIN_DEPLOY_ENABLED`      | Variable | Habilitar migraciones alojadas y publicación desde `main`     |

La credencial de Pages puede publicar en el destino compartido; los jobs separados no constituyen una frontera de aislamiento. Solo los colaboradores de confianza deben poder subir ramas a este repositorio. Las previews pueden ser públicas. No incluyas credenciales, datos reales ni recursos restringidos en la compilación.

Por diseño, el CI de un PR desde un fork se ejecuta sin secretos de despliegue y no publica una preview. Este recorrido desde un fork no se ha validado de extremo a extremo. GitHub puede requerir aprobación antes de ejecutar workflows desde un fork, según la política del repositorio; comprueba la política real sin dar por supuesta una configuración. Una integración en `main` dispara el workflow de CD, sujeto a sus controles de publicación.

## Evidencia registrada

- Los PR #2, #3 y #4 aportan evidencia de integración y previews; el ensayo del control de publicación corresponde a la ejecución `47578649267`.
- El primer despliegue a main siguió al PR #5 en el SHA `c20201c`: ejecución `47587637683`. Aplicó la migración técnica `20261128000000` y publicó el frontend.
- Estos registros no demuestran que las pruebas de guardia se ejecuten en CI. Consulta cada ejecución para conocer sus comprobaciones y resultado reales.

## Validar en orden

1. Con la publicación deshabilitada, verifica ambos jobs de CI en el PR de integración. Mantén `MAIN_DEPLOY_ENABLED` deshabilitado hasta que se haya revisado el destino real.
2. Habilita las previews y ejecuta el workflow en un PR de confianza del mismo repositorio. Confirma que la URL `pr-<number>` sirva la revisión verificada, que el único comentario del PR identifique el head y el merge commit probado, y que el frontend no haga solicitudes al servicio Supabase alojado. Los PR de forks y Dependabot no publican.
3. Demuestra el manejo de fallos en un PR de prueba aprobado: una comprobación fallida no debe publicar una nueva preview y el comentario no debe presentar ninguna compilación anterior como actual. Prueba el control de publicación alojada sin conceder acceso a la base de datos demo, no enviándole migraciones rotas deliberadamente.
4. Cuando se autorice, habilita la publicación de main y provoca un push a `main` mediante una integración aprobada. Verifica ambas comprobaciones, la migración de la demo alojada, la subida a Pages y la URL pública con el SHA de compilación esperado. Registra los enlaces del PR, la ejecución de Actions, la preview y el despliegue en la evidencia de F0.

Antes de la migración alojada y nuevamente antes de la publicación en producción, el workflow comprueba que la revisión probada siga siendo el head de `main`. Una API no disponible, una respuesta no válida o una revisión desactualizada detienen esa operación. Estas comprobaciones no son atómicas con la migración ni la publicación: `main` puede avanzar después de una comprobación, por lo que la serialización y la supervisión del operador siguen siendo importantes.

En pushes a main con publicación habilitada, el workflow compara el SHA exacto de la ejecución con el SHA servido por `https://lion-operations.pages.dev/build-sha.txt`. Si el diff neto solo contiene `docs/`, archivos Markdown README o CONTRIBUTING de la raíz, y plantillas de PR o issues, se omiten la migración alojada y la publicación; CI sigue ejecutándose. Una base desconocida o no verificable y otros cambios mantienen el pipeline completo. El resumen del job registra la decisión. Las comprobaciones de PR no cambian. Las previews de PR de confianza omiten la publicación cuando el primer padre del merge probado coincide con la base del evento y el diff neto contiene solo documentación según las mismas reglas. El comentario informa de la omisión intencionada y advierte que una preview anterior puede estar desactualizada. Si falta evidencia verificable, se mantiene la publicación.

## Verificar la omisión de un cambio solo de documentación

- En un PR de confianza del mismo repositorio que contenga solo el cambio de documentación, confirma que todas las comprobaciones requeridas pasen y que el comentario del PR informe de la omisión intencionada de la preview y advierta que una preview anterior puede estar desactualizada.
- Antes de integrar, registra el SHA servido por `https://lion-operations.pages.dev/build-sha.txt`. Después de que el mismo cambio llegue a `main` con la publicación habilitada, inspecciona el resumen de la ejecución y confirma que se omitieron la migración alojada y el despliegue; después confirma que el SHA servido no cambió. Registra los enlaces y resultados observados como evidencia.

## Recuperación

Deshabilita la variable de publicación correspondiente para detener futuras ejecuciones; cancela una ejecución que ya esté activa si es necesario. Para recuperar el frontend, identifica en Pages el último despliegue de producción que se sabe que funcionaba y vuelve a él; después verifica la URL y el SHA de compilación. Revertir el frontend no deshace las migraciones de la base de datos.

Si la migración tuvo éxito pero la publicación no, no supongas que se revirtió la base de datos ni vuelvas a ejecutar toda la entrega a ciegas. Inspecciona la ejecución, el historial de migraciones alojadas, el head actual de `main` y el despliegue de Pages; confirma qué revisión y esquema están realmente activos. Mantén el frontend servido compatible con el esquema aplicado, resuelve la causa y vuelve a intentar la publicación solo mediante una ejecución autorizada, actual y verificada. Si se rompe la compatibilidad, coordina por separado la recuperación de la base de datos mediante una copia de seguridad adecuada o una migración hacia adelante revisada; no alteres manualmente el historial de migraciones sin investigar. Ante un fallo de migración, inspecciona los logs y el historial antes de reintentar, y realiza una copia de seguridad o exportación según corresponda antes de hacer cambios manuales.

Diseña los cambios posteriores del esquema para que sean compatibles tanto con el frontend actualmente servido como con la revisión entrante durante el intervalo entre migración y publicación. Las comprobaciones del head no son atómicas, por lo que un operador debe supervisar los cambios concurrentes.
