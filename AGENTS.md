# homebrew-tap

Level: Installed by others

Use `KofTwentyTwo/standards` on `main` at `~/.local/share/standards`. For a fresh copy, run `git clone --depth 1 --branch main git@git.kof22.com:KofTwentyTwo/standards.git ../kof-standards` in bash.
Read `CORE.md`, `practice/agents.md`, `code/README.md` and `practice/changes.md`. For the files you change, see `practice/writing.md`.

## Commands

```bash
for recipe in Casks/*.rb Formula/*.rb; do ruby -c "$recipe" || exit 1; done
```

## Map

`Formula/` defines command-line packages. `Casks/` describes application downloads.

## Traps

Match each URL and checksum to the same published artifact. Ruby syntax checks cannot verify an artifact.

## Differences

None.
