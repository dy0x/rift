# Coding standards

Judgement calls for the reviewer. Mechanical checks (format, compile, tests, shellcheck) live in `.git/hooks/pre-push`, mirroring `.github/workflows/rust.yml`.

## Every agreed boundary case has a test

Each rule settled in the spec or grill (wrap-around, region sizes, suspended windows, tabbed groups, floating focus) maps to a named test that would go red if the rule broke. Flag any rule the diff implements without one.

## Adaptations live in their own commit

On `personal`, code changed to fit another branch (e.g. reading #719's shown view) lands as its own commit with its own test, never inside a merge commit. Flag merge commits whose diff against both parents contains hand-written code.
