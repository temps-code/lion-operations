import { Monitor, Moon, Sun } from "lucide-react";
import { StrictMode, useEffect, useState } from "react";
import { createRoot } from "react-dom/client";
import { BrowserRouter, Link, NavLink, Route, Routes } from "react-router";
import "./styles.css";
import { readTheme, themes, type Theme } from "./theme";
const labels = { light: "Claro", dark: "Oscuro", system: "Sistema" };
const icons = { light: Sun, dark: Moon, system: Monitor };
const themeKey = "lion-theme";

function initialTheme(): Theme {
  return readTheme(() => localStorage.getItem(themeKey));
}

function App() {
  const [theme, setTheme] = useState(initialTheme);
  const ThemeIcon = icons[theme];

  useEffect(() => {
    document.documentElement.dataset.theme = theme;
  }, [theme]);

  function changeTheme(next: Theme) {
    setTheme(next);
    try {
      localStorage.setItem(themeKey, next);
    } catch {
      // The selection still applies for this page when storage is unavailable.
    }
  }

  return (
    <>
      <header className="border-b border-current/20">
        <div className="mx-auto flex max-w-4xl flex-wrap items-center justify-between gap-4 px-6 py-4">
          <Link to="/" className="font-semibold">
            LION Operations
          </Link>
          <nav aria-label="Navegación principal" className="flex gap-4">
            <NavLink to="/" end>
              Inicio
            </NavLink>
            <NavLink to="/acerca">Acerca de</NavLink>
          </nav>
          <label className="flex items-center gap-2">
            <ThemeIcon size={18} aria-hidden="true" /> Tema
            <select
              value={theme}
              onChange={(event) => {
                const selected = themes.find(
                  (option) => option === event.currentTarget.value,
                );
                if (selected) changeTheme(selected);
              }}
            >
              {themes.map((option) => (
                <option key={option} value={option}>
                  {labels[option]}
                </option>
              ))}
            </select>
          </label>
        </div>
      </header>
      <main className="mx-auto max-w-4xl space-y-4 px-6 py-12">
        <Routes>
          <Route
            path="/"
            element={
              <>
                <h1 className="text-3xl font-bold">Inicio</h1>
                <p>Base técnica de LION Operations.</p>
              </>
            }
          />
          <Route
            path="/acerca"
            element={
              <>
                <h1 className="text-3xl font-bold">Acerca de LION</h1>
                <p>
                  Sistema web para la operación de una imprenta, desarrollado
                  como proyecto de grado.
                </p>
              </>
            }
          />
          <Route
            path="*"
            element={
              <>
                <h1 className="text-3xl font-bold">Página no encontrada</h1>
                <Link className="underline" to="/">
                  Volver al inicio
                </Link>
              </>
            }
          />
        </Routes>
      </main>
    </>
  );
}

const root = document.getElementById("root");
if (!root) throw new Error("Missing application root");
createRoot(root).render(
  <StrictMode>
    <BrowserRouter>
      <App />
    </BrowserRouter>
  </StrictMode>,
);
