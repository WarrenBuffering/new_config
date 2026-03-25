---
name: "golang"
description: "Go/Golang development standards including formatting with goimports, staticcheck linting, naming conventions, OpenAPI/Swagger code generation, sqlc database interactions, and constant management for HTTP handlers."
---

# Go Development

Use `goimports` to format your code.
Stay away from single-letter variable names, except for loop variables.
Follow the style of the repository you are working on, but generally, use the following rules:

- Use `goimports` to format your code
- Use `staticcheck` to check your code for common mistakes
- Pay attention to capitalization of names, as Go is case-sensitive
- Don't mix the cases of Http vs HTTP, URL vs Url, Id vs ID, etc. These should always be consistent upper or lower case.

In practice, this means you should probably look at several other .go files in the repository to see how they are formatted, and follow that style, even if unrelated to the task at hand.
Just be careful not to get confused when looking at unrelated files!

## Fullstack Applications

If the application we are working on is fullstack, i.e. has a frontend and a backend, we _always_ use Swagger/openapi to document the API and generate the client code.
As such, we will usually have a go generate directive in a file somewhere in our api or types package.
Don't forget to run `go generate` both before getting started, and after you finish.

## Database Interactions

We use `sqlc` for all database interactions, so you should have a `sqlc.yaml` file in the repository; we use `go generate` to run this as well, so one invocation of `go generate` from the repo root should be enough to generate.

## Constants and Magic Values

I HATE magic strings and numbers.
If you see a string or number that is used more than once, please create a constant for it.
However, BEFORE you do so, check if it is already defined in the codebase, somewhere else where it makes sense to import from.
Also, if the constant is something that ends up sent over an http handler, it should usually be defined in the swagger-generated types, which comes from openapi.yaml, so you should check there as well.
If it's not defined anywhere in the swagger types, you should add it there, and then use the generated type in your code.

Note, for large blobs of text, like prompts, sentences, etc, these do not need to be constants.
This rule mostly applies to things sent over HTTP, like API endpoints, error codes, etc.
Error messages can be defined inline if generated with fmt.Errorf or similar, unless we need to call errors.Is or errors.As on them, in which case they should be defined as a constant at the lowest package level that makes sense.
