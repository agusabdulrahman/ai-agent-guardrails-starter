import { defineConfig } from "vitest/config";

export default defineConfig({
  test: {
    environment: "node",
    include: ["src/**/*.{test,spec}.ts", "test/**/*.{test,spec}.ts"],
    // A test left as `.only` fails the run instead of silently skipping the rest of the suite.
    allowOnly: false,
    // Mocks never leak from one test into the next.
    restoreMocks: true,
  },
});
