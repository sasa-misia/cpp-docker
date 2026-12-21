# cpp-docker

A C++ development environment in Docker, integrated with VS Code. The only thing to install on your computer is Docker.

- **Works everywhere**: Windows, macOS (Intel and Apple Silicon) and Linux.
- **Everything inside**: GCC, CMake, Ninja, GDB, Valgrind, clang-format, clang-tidy, ccache and Boost.
- **Ready to debug**: press `F5` and stop at your breakpoints.
- **Comfortable terminal**: zsh with Oh My Zsh, suggestions and colours.

## Start

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and open it.
2. **With VS Code** (recommended): install the *Dev Containers* extension, open this folder and choose
   **Reopen in Container**.

   **From a terminal**: `docker compose up -d`, then `docker compose exec cpp zsh`.
3. Put a `.cpp` file in `scripts/`, open it and press `F5`.

The first time it builds the image, which takes some minutes.

## Learn more

| I want to… | Read |
| --- | --- |
| Compile, debug, find memory errors, use libraries | [User guide](docs/user-guide.md) |
| Know how the project is made | [How it works](docs/how-it-works.md) |
| Change the project | [Contributing](CONTRIBUTING.md) |
| See what changed | [Changelog](CHANGELOG.md) |

Free to use, change and share: [MIT licence](LICENSE).
