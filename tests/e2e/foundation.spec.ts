import { expect, test } from "@playwright/test";

test("navigates and opens a route directly after reload", async ({ page }) => {
  await page.goto("/");
  await expect(page.getByRole("heading", { name: "Inicio" })).toBeVisible();
  await page.getByRole("link", { name: "Acerca de" }).click();
  await expect(page).toHaveURL(/\/acerca$/);
  await page.reload();
  await expect(
    page.getByRole("heading", { name: "Acerca de LION" }),
  ).toBeVisible();
});

test("retains the chosen theme on reload", async ({ page }) => {
  await page.goto("/");
  const theme = page.getByRole("combobox", { name: "Tema" });
  await expect(theme).toHaveValue("system");
  await theme.selectOption("dark");
  await expect(page.locator("html")).toHaveCSS("color-scheme", "dark");
  await page.reload();
  await expect(theme).toHaveValue("dark");
});
