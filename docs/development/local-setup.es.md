# Configuración del desarrollo local

[English](local-setup.md) · **Español**

## Requisitos previos

- Node.js: usa la versión indicada en [`.node-version`](../../.node-version).
- pnpm: usa la versión de `packageManager` indicada en [`package.json`](../../package.json).
- Docker con un motor de contenedores Linux en ejecución: necesario **solo** para Supabase local. En Windows, Docker Desktop con el backend WSL 2 es la configuración verificada.

Ejecuta todos los comandos desde la raíz del repositorio. Para la entrega alojada y la recuperación, consulta la [guía de entrega](delivery.es.md); los reinicios de la base de datos local no afectan a la base de datos alojada.

## Ejecutar el frontend

```sh
pnpm install --frozen-lockfile
pnpm dev
```

Abre la URL local que muestra Vite. En esta etapa, el frontend no requiere Docker, Supabase ni variables de entorno.

## Ejecutar comprobaciones y pruebas

```sh
pnpm format:check
pnpm lint
pnpm typecheck
pnpm build
pnpm test
pnpm exec playwright install chromium
pnpm test:e2e
```

Vitest comprueba las preferencias de tema. Playwright inicia su propio servidor de desarrollo local y comprueba la navegación y la persistencia del tema en Chromium. Instala Chromium antes de la primera ejecución de Playwright y después de actualizar Playwright.

## Iniciar Supabase local

Inicia Docker y ejecuta lo siguiente. Usa la versión fijada de la CLI instalada con el proyecto; no ejecutes `supabase login` ni `supabase link` para el desarrollo local.

```sh
docker info --format '{{.OSType}}'
pnpm exec supabase --version
pnpm exec supabase start
pnpm exec supabase status
```

Docker debe indicar `linux`. El primer inicio de Supabase descarga imágenes de contenedores y puede tardar varios minutos.

### Verificar la migración técnica

**Advertencia:** `db reset --local` elimina los datos de la base de datos local y vuelve a aplicar las migraciones. Ejecútalo solo cuando puedas descartar esos datos locales.

```sh
pnpm exec supabase db reset --local
pnpm exec supabase migration list --local
```

Comprueba que `target.kind` sea `local` y que la migración `20261128000000` aparezca como aplicada. Esta migración solo crea el esquema `lion_foundation`; no añade tablas de negocio ni datos iniciales.

Al terminar, detén la pila local:

```sh
pnpm exec supabase stop
```
