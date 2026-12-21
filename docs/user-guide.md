# User guide

## Where to put your files

Your programs go in `scripts/` and your data in `data/`: git ignores them, so your work stays yours. The whole folder is shared
with the container, where it is called `/workspace`.

## One file

Open it and press `F5`: it is compiled into `bin/`, next to it, and stops at your breakpoints. Values appear next to the
code and in *Variables*. `Ctrl+Shift+B` only compiles.

## All the files

Each `.cpp` file directly inside `scripts/` becomes a program. With no files there, the ones in `examples/` are used.

```bash
cmake --preset debug && cmake --build --preset debug        # build/debug/
cmake --preset release && cmake --build --preset release    # build/release/
```

In VS Code use the CMake panel: choose a preset, then the program to build or debug.

| Preset | For |
| --- | --- |
| `debug` | Development: it stops with an explanation on memory errors and undefined behaviour |
| `release` | Speed |

## Find problems

```bash
valgrind build/release/hello                    # memory: only with release, it does not mix with debug
clang-tidy -p build/debug scripts/hello.cpp     # common mistakes
clang-format -i scripts/hello.cpp               # format; VS Code does it when you save
gdb build/debug/hello                           # debugger in the terminal
```

## Libraries

Boost headers are ready for every program. For another library of Debian, add its `-dev` package to `docker/Dockerfile`, rebuild
with `docker compose up -d --build`, then add `find_package` and `target_link_libraries` to `CMakeLists.txt`. `F5` does not
use CMake: for a library to link, use the CMake panel.

## Files other than code

CSV files have coloured columns, or a table with *Edit csv*. Word, Excel, PowerPoint, PDF and pictures open as a preview.
JSON, YAML and Markdown are formatted when you save.

## Names

| What | Name |
| --- | --- |
| Service | `cpp` |
| Container | `cpp-dev` |
| Image | `cpp-dev:latest` |

## Coming from the first version

The names changed, so remove the old container with `docker compose down` **before** updating, or later from Docker Desktop. The old image
can be deleted too.

## Problems

| Problem | Solution |
| --- | --- |
| Files belong to another user (Linux) | Copy `.env.example` to `.env`, set your `id -u` and `id -g`, then `docker compose up -d --build` |
| *undefined reference* with `F5` | The program needs a library to link: use the CMake panel |
| CMake does not see a new file | `cmake --preset debug` again |
| A program on macOS or Windows does not start outside | It is a Linux program: run it in the container |
