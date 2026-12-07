<div align="center">

# LION Operations — Sistema de gestión para imprentas

**Sistema web de proyecto de grado para la operación de una imprenta.**

![React](https://img.shields.io/badge/React-20232A?style=for-the-badge&logo=react&logoColor=61DAFB)
![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=for-the-badge&logo=typescript&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-646CFF?style=for-the-badge&logo=vite&logoColor=white)
![Tailwind CSS](https://img.shields.io/badge/Tailwind_CSS-0F172A?style=for-the-badge&logo=tailwindcss&logoColor=38BDF8)
![Supabase local](https://img.shields.io/badge/Supabase-Local-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)

![Etapa: Fundación](https://img.shields.io/badge/Etapa-Fundaci%C3%B3n-7C3AED?style=flat-square)
![Proyecto de grado](https://img.shields.io/badge/Tipo-Proyecto_de_grado-475569?style=flat-square)

[English](README.md) · **Español**

[Sitio publicado](https://lion-operations.pages.dev/) · [Flujo](#flujo-de-negocio) · [Estado del proyecto](#estado-del-proyecto) · [Inicio rápido](#inicio-rápido) · [Documentación](#documentación)

</div>

---

## Flujo de negocio

**Primer flujo previsto:** `Cotización → Trabajo`. Este flujo aún no está implementado.

El alcance previsto abarca clientes, servicios, cotizaciones, trabajos y pagos. La implantación comercial y la facturación fiscal quedan fuera del alcance.

## Estado del proyecto

Este repositorio es público para mostrar el trabajo desde su fundación. El código visible, la fundación técnica desplegada y la funcionalidad de negocio aún en definición son etapas distintas; su publicación no implica un producto terminado.

| Estado                             | Qué significa                                                                                                                                                  |
| ---------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Verificado en local                | Base del frontend con navegación y temas, Supabase local con una migración técnica y pruebas automatizadas. No incluye tablas de negocio.                      |
| Fundación técnica F0               | Se han ejercitado CI, previews y el primer despliegue técnico; el [sitio publicado](https://lion-operations.pages.dev/) muestra la base de navegación y temas. |
| Funcionalidad de negocio pendiente | El flujo de cotización a trabajo, la autenticación y la demo interactiva aún no están implementados.                                                           |

## Tecnologías

- **Frontend:** React, TypeScript, Vite, React Router y Tailwind CSS.
- **Backend local:** Supabase y PostgreSQL mediante Docker. El frontend aún no se conecta a Supabase.
- **Verificación:** Vitest, Playwright y un workflow de GitHub Actions.

## Inicio rápido

Usa la versión de Node.js indicada en [`.node-version`](.node-version) y la de pnpm en [`package.json`](package.json). No necesitas Docker para ejecutar el frontend.

```sh
pnpm install --frozen-lockfile
pnpm dev
```

Abre la URL local que muestra Vite.

## Documentación

- [Entorno de desarrollo local](docs/development/local-setup.es.md) — requisitos, comprobaciones, pruebas y Supabase local.
- [Guía de entrega](docs/development/delivery.es.md) — evidencias, controles y recuperación del despliegue.
- [Guía de contribución](CONTRIBUTING.es.md) — ramas, commits, PRs y seguimiento del trabajo.
