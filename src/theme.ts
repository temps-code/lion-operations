export const themes = ["light", "dark", "system"] as const;
export type Theme = (typeof themes)[number];

export function readTheme(readSaved: () => string | null): Theme {
  try {
    const saved = readSaved();
    return themes.find((theme) => theme === saved) ?? "system";
  } catch {
    return "system";
  }
}
