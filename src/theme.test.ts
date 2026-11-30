import { describe, expect, it } from "vitest";
import { readTheme } from "./theme";

describe("readTheme", () => {
  it.each(["light", "dark", "system"])("restores %s", (theme) => {
    expect(readTheme(() => theme)).toBe(theme);
  });

  it.each([null, "unknown"])("falls back to system for %s", (theme) => {
    expect(readTheme(() => theme)).toBe("system");
  });

  it("falls back to system when storage is unavailable", () => {
    const unavailable = () => {
      throw new Error("Storage unavailable");
    };
    expect(readTheme(unavailable)).toBe("system");
  });
});
