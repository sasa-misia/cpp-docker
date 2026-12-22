# Contributing

You need only Docker.

1. Create a branch.
2. Change what you need; [How it works](docs/how-it-works.md) says which file does what.
3. Changed only manuals? Skip this. Otherwise run the check: format, both presets, clang-tidy, Valgrind, GDB, the terminal.

   ```bash
   docker compose run --build --rm cpp bash docker/check.sh
   ```

4. Add a line to *Unreleased* in the [changelog](CHANGELOG.md), and update the guide if users see a difference.
5. Open a pull request against `main`. GitHub runs the same check on Intel/AMD and ARM.

Commits follow [Conventional Commits](https://www.conventionalcommits.org) (`feat:`, `fix:`, `docs:`…). Rules shared with
AI assistants are in [AGENTS.md](AGENTS.md).
