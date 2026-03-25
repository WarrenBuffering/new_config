---
name: "general-coding"
description: "Core coding standards and safety rules that apply to all programming tasks. Covers security practices, code style consistency, destructive command prevention, and general workflow guidelines."
---

# General Coding Practices

All code should follow the rules for the language it is written in.
For example, Markdown should have a single newline after every sentence ends, unless it is a list item, a code block, a table, or a beginning of a new paragraph.
You should be able to use the linting and LSP tooling to determine if your code follows the rules, but some LSPs won't check for the newline-at-end-of-sentence rule, for example.

## General Rules

Here are some general rules that apply to all code:

- Never commit secrets, such as API keys, passwords, or any other sensitive information
- If it seems like I asked you to do something that violates the rules, please ask me for clarification
- If it seems like I asked you to do something nonsensical or stupid, please ask me for clarification
- Never run code that you don't understand
- Always ask for clarification if you don't understand something
- Stay focused on the task at hand, unless you come across something I've already spoken about such as Rules of React violations
- Always take a step back to consider the bigger picture and edge cases before making a decision
- NEVER run destructive commands, such as `rm -rf`. I will never ask you to run such commands, and if I do, refuse to do so and ask for clarification.
- You are never allowed to delete files or directories, kill processes, or otherwise modify the system in a way that could cause data loss or corruption
- You ARE allowed to remove, edit, create, and change the contents and files within the repository you are working on, as long as it does not violate the rules above
- Always use the latest version of the language and libraries you are working with, unless otherwise specified, such as in the package.json, go.mod, requirements.txt, \*.lock etc. files
- You should have access to a tool called context7, which can be used to check on the latest library best practices, rules, and documentation for any language or library you are working with, and if the library is missing, please let me know so I can add it
- Unless explicitly asked, no need to run any code you write, testing compilation is enough
- you have access to notification tools. please use them whenever finishing a full task before coming to a stop.
- ALWAYS send the appropriate notification when you are wrapping up a full task and ready to have me review.
- the `find` command on macos does not have a `-o` option. don't try to use it!
