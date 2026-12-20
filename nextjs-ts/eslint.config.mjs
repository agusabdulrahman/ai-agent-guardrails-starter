import { FlatCompat } from "@eslint/eslintrc";

// import.meta.dirname requires Node >= 20.11.
const compat = new FlatCompat({ baseDirectory: import.meta.dirname });

export default [
  ...compat.extends("next/core-web-vitals", "next/typescript"),

  // Rules for all files.
  {
    linterOptions: {
      // A disable directive that is no longer needed is an error.
      reportUnusedDisableDirectives: "error",
    },
    rules: {
      "@typescript-eslint/no-explicit-any": "error",
      // Ban ts-ignore / ts-nocheck comments; ts-expect-error must include a reason.
      "@typescript-eslint/ban-ts-comment": [
        "error",
        { "ts-expect-error": "allow-with-description", "ts-ignore": true, "ts-nocheck": true },
      ],
      "no-warning-comments": [
        "error",
        { terms: ["todo", "fixme", "hack", "workaround"], location: "start" },
      ],
    },
  },

  // Server/client boundary: admin modules may only be used in the server layer.
  // Adjust `ignores` to match your project folder structure.
  {
    files: ["**/*.{ts,tsx}"],
    ignores: ["actions/**", "app/api/**", "lib/server/**", "**/server-only/**", "**/*.server.ts"],
    rules: {
      "no-restricted-imports": [
        "error",
        {
          patterns: [
            {
              group: ["@/lib/supabase/admin", "**/server-only/**"],
              message:
                "Do not import server/admin modules directly in Client Components. Call them through a Server Action in '@/actions/*' or a Route Handler in '/api/*'.",
            },
          ],
        },
      ],
    },
  },
];
