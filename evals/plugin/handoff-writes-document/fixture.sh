#!/usr/bin/env bash
# A small search module with one commit and an uncommitted change to src/search.js, so the
# handoff has working-tree state to find that the prompt does not call uncommitted.
set -euo pipefail
git init -q
mkdir -p src test
cat > package.json <<'JSON'
{ "name": "shop", "private": true, "type": "module", "scripts": { "test": "node --test" } }
JSON
cat > src/search.js <<'JS'
export const search = (index, term) => index.filter((p) => p.name.toLowerCase().includes(term));
JS
cat > test/search.test.js <<'JS'
import test from "node:test";
import assert from "node:assert/strict";
import { search } from "../src/search.js";

test("finds a renamed product", () => {
  const index = [{ id: 1, name: "Blue Mug" }];
  const products = new Map([[1, { id: 1, name: "Ocean Mug" }]]);
  assert.equal(search(index, "ocean", products).length, 1);
});
JS
git add -A && git -c user.name=eval -c user.email=eval@example.com commit -qm "feat(search): add product search"
cat > src/search.js <<'JS'
export const search = (index, term, products) =>
  index
    .filter((p) => p.name.toLowerCase().includes(term))
    .map((p) => ({ ...p, name: products.get(p.id).name }));
JS
