import { defineConfig, mergeConfig } from "vitest/config";
import viteConfig from "./vite.config.ts";

// Reuses vite.config.ts (plugins, aliases) so tests resolve modules exactly like the app.
// Add this file to the "include" list of tsconfig.node.json so `tsc -b` type-checks it.
export default mergeConfig(
  viteConfig,
  defineConfig({
    test: {
      environment: "jsdom",
      include: ["src/**/*.{test,spec}.{ts,tsx}"],
      // A test left as `.only` fails the run instead of silently skipping the rest of the suite.
      allowOnly: false,
      // Mocks never leak from one test into the next.
      restoreMocks: true,
    },
  }),
);
