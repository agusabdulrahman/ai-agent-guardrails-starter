import { FlatCompat } from "@eslint/eslintrc";

// import.meta.dirname butuh Node >= 20.11.
const compat = new FlatCompat({ baseDirectory: import.meta.dirname });

export default [
  ...compat.extends("next/core-web-vitals", "next/typescript"),

  // Aturan umum untuk semua file.
  {
    linterOptions: {
      // `eslint-disable` yang sudah tidak dibutuhkan dianggap error.
      reportUnusedDisableDirectives: "error",
    },
    rules: {
      "@typescript-eslint/no-explicit-any": "error",
      // Larang @ts-ignore / @ts-nocheck; @ts-expect-error wajib disertai alasan.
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

  // Batas server/client: modul admin hanya boleh dipakai di lapisan server.
  // Sesuaikan `ignores` dengan struktur folder proyek Anda.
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
                "Jangan impor modul server/admin langsung di Client Component. Panggil melalui Server Action di '@/actions/*' atau Route Handler di '/api/*'.",
            },
          ],
        },
      ],
    },
  },
];
