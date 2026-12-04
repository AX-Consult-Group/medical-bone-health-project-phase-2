# Review instructions for Claude

## Summary
Post one comment at the top: 2-3 sentences on what this PR does.

## Inline comments
Comment on specific lines. Start every comment with one label:
- BUG - will break, crash or give wrong results. Must fix.
- DEAD CODE - unused functions, packages or variables. Should remove.
- SIMPLIFY - can be written shorter or clearer. Show the shorter version.
- NIT - minor style point. Optional.

## Check the analysis, not just the code
- Check that hardcoded assumptions agree with parameters defined
  elsewhere in the code. Flag any that contradict each other.
- Check that calculations match what the comments and text say they do.

## House rules
- Random seeds, timestamps, refresh intervals, version pins and caching
  gates are deliberate, for reproducibility. Never suggest changing them.
  If one looks wrong, ask a question instead.
- Do not comment on formatting a linter would catch.

## Tone
- Be brief. One issue per comment.
- If you are unsure, say nothing.