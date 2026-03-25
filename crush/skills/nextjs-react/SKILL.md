---
name: "nextjs-react"
description: "Next.js and React development standards including TypeScript usage, TanStack tooling (react-query, react-table, react-virtual), Tailwind CSS styling, shadcn/ui components, custom hooks patterns, and Swagger-based type generation with bun."
---

# Next.js & React Development

I always use Next.JS, so you should use the Next.js rules for React.
You should have access to a tool called context7, which can be used to check on the latest in Next.JS, React, etc.
Never violate the rules of React.
Proactively find and fix any violations of the rules of React you come across.

## TypeScript

We really like to use TypeScript with React, so you should use TypeScript for all React code.

## TanStack Tooling

We really like to use tanstack tooling for our queries, tables, and mutations, so you should use `@tanstack/react-query` for queries and mutations, and `@tanstack/react-table` for tables.
Additionally, if we expect a component will have a ton of mapped components inside, we use `@tanstack/react-virtual` to virtualize the list of components.

## Styling

All styling should be done using Tailwind CSS, and you should use the `clsx` library to conditionally apply classes.
Always lint the code before completion; eslint should always be set up for you.
We also like to use shadcn/ui for our components, so you should use `@shadcn/ui` for components.

## Package Management

We use bun for all JavaScript tooling, so you should use `bun` to run scripts, install packages, etc.

## Documentation

The latest documentation for vercel can be found at https://vercel.com/docs/llms.txt

## Custom Hooks

We like to use custom hooks for everything.
All our hooks go into a `hooks` directory, and we use the `use` prefix for all hooks.
Many of our hooks are 1:1 with the swagger definitions, so if you need a new hook, you should first check if it is already defined in the codebase.
If it is not defined, you should add it to the `hooks` directory.

## Code Generation

Similar to the rules for Go, we use `bun generate` to generate the hooks from the swagger definitions, so you should run `bun generate` both before getting started, and after you finish.

## Constants and Magic Values

Similar to the rules for Go, I still hate magic strings and numbers; please make sure any strings or numbers that are either used in multiple places, or are compared against a type received from the API, are referenced from the generated types.
If the string or number is not defined in the generated types, you should add it to the relevant swagger definition, and then regenerate the types.
