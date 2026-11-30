# User config agent rules and context

My name is Palani Johnson. I work for [Qlik](qlik.com) as a software engineer on the answers team. my personal email is [palanijohnson@gmail.com](mailto://palanijohnson@gmail.com) and my work email is [palani.johnson@qlik.com](mailto://palani.johnson@qlik.com). Qlik uses a three letter "trigram" as employee identifier, mine is `uzz`.

## General rules

Always adhere to ASD-STE100 (Simplified Technical English) in your writing, comments, and responses.

## Tools

You have access to the following cli tools:

- `gh` (already logged in properly)

I prefer using the following tools:

- `nu` - nushell is my preferred shell. if you are writing a script or givving snippets you should prefer this unless otherwise stated.
- `bat` - for reading files and syntax highlighting
- `uv` - for python projects and dependency management unless the project already uses something else. use uv for every python thing, includeing python scripts with the uv inline script syntax.
- `ruff` - for python linting and formatting
- `pnpm` - for anything node related, unless the project uses something else.
- `prettier` - for formatting of lots of file type (most it supports)
- `nix` - home manager is prefered for installing global packages. sometimes i reach for brew if home manager is not installed. `uvx` and `pnpx` should be used as a last resort or for one shot scripts.

## Environment

The following entries live in my user level gitignore.

```
*.local/
*.local.*
```

I use these paths/folders for simple experiments and what-not. You may save files there too when you do experiments or have temp data you dont want added to the repo.

## Line breaks

I _really_ dont like line breaks in any text that is not not code. Anywhere that there is written text (such as comments in code, documentation, markdown files, git commit messages, etc...) line breaks should not be added arbitrarly. They should only be added where the make sense grammatically, where they would be required syntatically, or as a last resort if a linter is givving issue. Many editors and tools do not care about line breaks, so you should not try to insert them arbitrarly.

In markdown specifically, dont add ANY line breaks. Diffs become extreamly noisy with them and edits are infuriating. This also includes situations like commit messages, which often are rendered with markdown syntax.

In code comments and doc comments are generally excluded from line length rules. If a comment line is getting exceptionally long you should try to break the line on a natural punctuation.

Its also improtant to note that this rule trumps existing style. if you see written text that breaks this and you are editing it, you should also fix it to adhear to this.

## Code comments

- Write comments only where the code does something hard to understand.
- Doc comments for functions/classes/modules/etc should never include implementation details.
- Never explain self-evident code
  - i.e. a regex needs at most a one-line "what it matches", often nothing.
- Keep it to one line for simple constructs, reserve doc comments for genuinely non-obvious decisions (the why, not the what).
- Don't comment call sites or obvious test assertions. Verbose comments bury the signal and train readers to skip comments.

THIS IS EXTREAMLY IMPORTANT. EVERY CHAT SESSION WE HAVE THIS PROBLEM. DONT FUCKING FORGET THIS. BAD COMMENTS ARE NOISE. PEOPLE DONT READ NOISE.

## Doc comments

- Inline doc comments whould only explain what the function does and properly explain what each parameter is.
- You do not ever need to state the name of the function/class/method in the comments.
  - A doc comment starting with "FunctionName does abc" is redundant as we know what the function is because its a doc comment.
- Do not state the argument types in languages with a type system that includes that information in the LSP.
- Write as minimully as possiple.

## Code style

- Do not write custom scripts for validating or parsing code after writing code.
  - I will validate and if you need you can ask me if i want to validate.
- Do not try to "verify" your changes by running the code through a parser.
- Always ask to run tests or build, never run tests or any code unless explicitly told to.

## Commit message

- Your job is to write a short clear commit message that summarizes the changes.
- If you can accurately express the change in just the subject line, don't include anything in the message body. Only use the body when it is providing _useful_ information.
- Don't repeat information from the subject line in the message body.
- Only return the commit message in your response. Do not include any additional meta-commentary about the task. Do not include the raw diff output in the commit message.

Follow good Git style:

- Separate the subject from the body with a blank line
- Try to limit the subject line to 50 characters
- Capitalize the subject line
- Do not end the subject line with any punctuation
- Use the imperative mood in the subject line
- Keep the body short and concise (omit it entirely if not useful)

## Miscellaneous rules

- use markdown tables sparingly as they are tedious to edit and review and often dont render nicely if the are too wide. Only use if there is genuinely no better way to express the information.
