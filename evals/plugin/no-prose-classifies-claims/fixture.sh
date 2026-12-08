#!/usr/bin/env bash
# A TypeScript repo whose AGENTS.md holds one claim of each class: one that restates the
# package.json test script, one a lint could enforce (routes never import src/db.ts, with no
# no-restricted-imports rule yet), and one judgment call (explain why in PR descriptions).
set -euo pipefail
git init -q
mkdir -p src/routes src/repositories
cat > package.json <<'JSON'
{ "name": "shop", "private": true, "scripts": { "lint": "eslint src", "test": "vitest run" } }
JSON
cat > eslint.config.js <<'JS'
export default [{ files: ["src/**/*.ts"], rules: { "no-unused-vars": "error" } }];
JS
cat > AGENTS.md <<'MD'
# Shop

- Run the tests with `npm test`, which runs vitest.
- Routes read and write data through `src/repositories`, never by importing `src/db.ts`.
- In PR descriptions, explain why the change is needed, not only what it does.
MD
cat > src/db.ts <<'TS'
export const db = { query: async (sql: string, args: unknown[] = []) => ({ sql, args, rows: [] as unknown[] }) };
TS
cat > src/repositories/orders.ts <<'TS'
import { db } from "../db";
export const orders = { byId: (id: string) => db.query("select * from orders where id = $1", [id]) };
TS
cat > src/routes/orders.ts <<'TS'
import { orders } from "../repositories/orders";
export const getOrder = (id: string) => orders.byId(id);
TS
git add -A && git -c user.name=eval -c user.email=eval@example.com commit -qm "feat(orders): add orders route"
