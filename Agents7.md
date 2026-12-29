# Agents7.md - ct

## ask.sh

- `ask.sh` is only the menu: one `elif` per TaskID, each starts a script in `ask.d/`.
- Every section has its own block of ten IDs: RUN 1, BUILD 11, SETUP 21, MAINTENANCE 31, CLEANUP 41.
- `ask.d/lib.sh` is not a task. It changes to the project root, loads `~/.cargo/env` and holds
  `step` (prints what happens) and `run` (prints the command, runs it, stops on an error).
- New task: add the script in `ask.d/` (executable), the `elif` branch and the menu row.
- There is no Mac task: the build needs `osxcross`, which is not in the repo.

## Layout

- In `update()` in `src/main.rs`, the status bar must be added before the `CentralPanel`,
  otherwise it covers the end of a long text.

## Commentor comments

Explanations of the code are in `<dir>/.comments.d/<file>.cmt`, not in the source. Update the
`.cmt` file together with the source file. Task 32 creates missing files and never overwrites.
