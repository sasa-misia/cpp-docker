# How it works

```mermaid
flowchart LR
    D[docker/Dockerfile] --> I[image cpp-dev] --> C[container cpp-dev]
    V[VS Code] -->|.devcontainer| C
    F[this folder] <-->|/workspace| C
    C --> T1[F5: g++ on one file] & T2[CMake presets: all files]
```

| File | Job |
| --- | --- |
| `docker/Dockerfile` | The image: tools, user, terminal |
| `docker/zshrc` | The terminal |
| `docker/check.sh` | The check of the project |
| `compose.yaml` | Names, folder and permissions of the container |
| `.devcontainer/` | VS Code: extensions and settings |
| `.vscode/` | `F5` and its compilation |
| `CMakeLists.txt`, `CMakePresets.json` | One program per file, with two presets |
| `.clang-format` | The style of the code |
| `examples/` | A small program that proves that everything works |

## Decisions

- **The container has fewer protections** (`SYS_PTRACE`, `seccomp=unconfined`) because GDB needs it, and `sudo` asks no password.
  It is a workshop: do not publish it as a service.
- **C++20 without the scan for modules**: the flags that GCC wants for modules stop clang-tidy.
- **The project is not copied into the image**, only shared: a new image is needed only when the tools change.
- **The history of the terminal** is in a Docker volume, so it survives a rebuild.
