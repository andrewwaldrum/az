# Shell commands

Read the Bash style section of ../CLAUDE.md and inspect nearby commands
before editing. Use ffind and ccode as examples for search commands.

- Keep the main function readable as a list of steps in priority order.
  Give each search a named function and use early returns such as
  `find_exact "$_search" && return 0`.
- Separate selection from actions. Print one path per line and return
  success only when a search finds a match. Preserve failures from actions.
- Handle one input in each function. Use ez or ez_arg for arguments and
  piped lines. Keep paths with spaces intact.
- Test precedence with competing matches, no matches, and piped input.
  Use a stub for commands that launch an editor.
