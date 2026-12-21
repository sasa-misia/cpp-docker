#!/bin/bash
# Everything that must pass before a commit, run inside the container (docs: CONTRIBUTING.md).
set -euo pipefail
cd /workspace

clang-format --dry-run --Werror examples/*.cpp
# a build folder of its own, and only the example: your scripts/ may be half written
folder=$(mktemp -d)
cp -r CMakeLists.txt CMakePresets.json examples "$folder"
cd "$folder"
for preset in debug release; do
    cmake --preset "$preset"
    cmake --build --preset "$preset"
    "build/$preset/hello"
done
clang-tidy -p build/debug --quiet --warnings-as-errors='*' examples/*.cpp
valgrind --quiet --error-exitcode=1 build/release/hello
gdb --batch -ex 'break main' -ex run -ex 'info locals' build/debug/hello | grep -q 'Breakpoint 1, main'
zsh -ic 'whence _zsh_autosuggest_start _zsh_highlight' > /dev/null
echo "All checks passed"
