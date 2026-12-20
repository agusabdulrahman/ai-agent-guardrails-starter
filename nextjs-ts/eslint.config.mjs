import { FlatCompat } from "@eslint/eslintrc";
const compat = new FlatCompat({ baseDirectory: import.meta.dirname });

export default [
  ...compat.extends("next/core-web-vitals", "next/typescript"),
  {
    rules: {
      "@typescript-eslint/no-explicit-any": "error",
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
      "no-warning-comments": [
        "error",
        { terms: ["todo", "fixme", "hack", "workaround"], location: "start" },
      ],
    },
  },
];
