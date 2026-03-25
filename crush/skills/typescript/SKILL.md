---
name: "typescript"
description: "TypeScript development standards including strict typing practices, avoiding 'any' type, and guidelines for when to use specific vs general types."
---

# TypeScript Development

We use TypeScript for all JavaScript code.
Don't use `any` as a type, unless it is absolutely necessary.
Most times, it is not necessary.
Sometimes, using an extremely specific type isn't as necessary as using a more general type, but for simple types, use the most specific type you can (exceptions for exotic components, library types, etc. are allowed).
