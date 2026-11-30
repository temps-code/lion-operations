import { defineConfig, devices } from "@playwright/test";

const baseURL = "http://127.0.0.1:4190";

export default defineConfig({
  testDir: "./tests/e2e",
  use: { baseURL, ...devices["Desktop Chrome"] },
  webServer: {
    command: "pnpm dev --host 127.0.0.1 --port 4190 --strictPort",
    url: baseURL,
    reuseExistingServer: false,
  },
});
