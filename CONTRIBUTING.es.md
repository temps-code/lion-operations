# Contribuir a LION Operations

[English](CONTRIBUTING.md) · **Español**

Usa inglés para los nombres de ramas, mensajes de commit, títulos y descripciones de PR, issues y etiquetas. La documentación del proyecto puede incluir una versión secundaria en español. La única plantilla operativa de PR de GitHub está en inglés.

## Ramas y pull requests

- `main` es la rama de publicación. `develop` es la rama de integración.
- Comienza el trabajo desde `develop` en una rama llamada `type/short-description`, como `feat/project-foundation` o `fix/theme-persistence`.
- `main` y `develop` están protegidas para todos, incluidos los administradores: los cambios requieren un PR y las comprobaciones aprobadas de frontend y `supabase-local`. No se requieren aprobaciones. Se prohíben los force pushes y el borrado de ramas; no se exige historial lineal.
- Están disponibles merge commit, squash merge y rebase merge. Habitualmente integra los PR de trabajo en `develop` mediante squash; promueve `develop` a `main` mediante un PR separado con un merge commit. Conserva `develop` después de la promoción.
- Antes de integrar, revisa el diff y confirma que las comprobaciones obligatorias hayan pasado. No se requiere issue vinculado ni etiqueta para integrar.

## Commits, issues y etiquetas

- Usa Conventional Commits para los commits y títulos de PR: `type(optional-scope): description`. Por ejemplo, `feat(foundation): establish the LION project foundation`.
- Agrupa código, pruebas y documentación por entregable. Mantén el PR fácil de revisar; explica los diffs generados por separado o divide el trabajo no relacionado.
- Usa issues para entregables, defectos y decisiones que merezcan seguimiento. Vincula un issue con `Refs #N` si permanece abierto o con `Closes #N` si la integración cumple sus criterios de aceptación.
- Cuando sea útil, aplica una de las etiquetas `type:feature`, `type:bug`, `type:chore` o `type:docs` para describir el propósito principal. No se necesita ninguna etiqueta para aprobar.
- Mantén las estimaciones PXP, el tiempo real y la evidencia en el issue cuando exista, o en el PR en caso contrario.

## Verificación

Sigue la [guía de desarrollo local](docs/development/local-setup.es.md) para las comprobaciones del frontend, pruebas de navegador y verificación de migraciones de Supabase. Registra en el PR qué pasó o no se ejecutó. Para los controles de publicación y la recuperación, consulta la [guía de entrega](docs/development/delivery.es.md).

Mantén fuera de Git las credenciales, los datos reales de clientes, los resultados de compilación generados y la planificación interna.
