[![Open in OpenSCAD Customizer](https://img.shields.io/badge/Open%20in-OpenSCAD%20Customizer-f9d72c)](https://openscad.app/#/gh/thom404/pebble_v3_mount_openscad)

# OpenSCAD project template

A reusable GitHub template for parametric OpenSCAD projects. Create a
repository from it to get a reproducible dev container, a pinned BOSL2
dependency, a small Makefile, CI renders, and automated dependency updates.

## Create a project

1. On this page, choose **Use this template → Create a new repository**.
2. Clone it with the BOSL2 submodule:

   ```sh
   git clone --recurse-submodules <your-repo-url>
   # or after a normal clone:
   git submodule update --init --recursive
   ```

3. Replace `model.scad` with your model. Keep the `include <BOSL2/std.scad>`
   line if you use BOSL2.
4. Run `make`.

## Building

```sh
make            # out/model.stl and out/model.3mf
make png        # out/model.png
make clean
make help
```

Override the model or output name without editing the Makefile:

```sh
make MODEL=parts/bracket.scad NAME=bracket
make OPENSCAD=/path/to/openscad
make EXTRA_SOURCES=imported.stl   # rebuild when an imported mesh changes
```

`OPENSCADPATH` is set to `vendor/`, so `include <BOSL2/std.scad>` resolves
against the submodule without a global library install. Outside the container,
set it yourself:

```sh
OPENSCADPATH="$PWD/vendor" openscad model.scad
```

The pinned dev container image uses a recent OpenSCAD where `--render` takes a
value (`--render=true`). On OpenSCAD 2021.01, override the PNG flags:

```sh
make png PNG_FLAGS='--imgsize=1600,1200 --viewall --autocenter --render'
```

## Dev container

`.devcontainer/` builds the official `openscad/openscad:trixie` image pinned by
digest, adds `git` and `make`, and starts as a non-root user. Open the
repository in VS Code and choose **Reopen in Container**.

The container pins these VS Code extensions in
`.devcontainer/devcontainer.json`:

- [OpenSCAD Preview](https://marketplace.visualstudio.com/items?itemName=thijsdaniels.vscode-openscad-preview)
- [OpenSCAD Language Support](https://marketplace.visualstudio.com/items?itemName=Leathong.openscad-language-support)

Extensions are installed on **Rebuild Container**, not when a running container
is reused. Open `model.scad` and press `Ctrl+Shift+V` for the in-editor preview.
`F5` starts the external OpenSCAD GUI and does not work inside the container;
use `make png` for headless renders.

## CI

`.github/workflows/render.yml` renders the model on every push and pull
request, and uploads `out/` as the `openscad-exports` artifact. It builds the
same `.devcontainer` image that you use locally, so CI and the dev container
always run the same OpenSCAD version.

## Dependency updates

Two mechanisms keep dependencies current:

| Dependency | Updated by |
| --- | --- |
| BOSL2 submodule | `update-dependencies.yml` (latest release tag) |
| OpenSCAD base image digest | `update-dependencies.yml` |
| Dev container extension pins | `update-dependencies.yml` |
| GitHub Actions versions | Dependabot (`.github/dependabot.yml`) |

`update-dependencies.yml` runs every Monday and on manual dispatch. It updates
the BOSL2 submodule to the latest release tag, resolves the current digest of
`openscad/openscad:trixie`, and checks the VS Marketplace for newer extension
versions. It renders the model with `make all` before pushing the
`chore/update-dependencies` branch and opening or updating a pull request.

For the workflow to open pull requests, allow write access for the repository
token: **Settings → Actions → General → Workflow permissions → Read and write**.
If your organization forbids that, add a fine-grained personal access token as
`secrets.DEPENDENCY_UPDATE_TOKEN`; the workflow uses it instead of
`secrets.GITHUB_TOKEN` when it is present.

> Pull requests opened with `GITHUB_TOKEN` do not trigger other workflows. The
> update workflow therefore renders the model itself; check the workflow run log
> for the verification result.

## Repository layout

```
.devcontainer/        reproducible OpenSCAD development environment
.github/workflows/    render CI and dependency updates
.github/dependabot.yml
model.scad            example parametric model
Makefile              build targets
vendor/BOSL2/         BOSL2 submodule (pinned)
out/                  build output (ignored)
docs/agents/          agent workflow notes (issue tracker, triage, domain docs)
```

## Agent workflow

`AGENTS.md` and `docs/agents/` describe how agent skills should use GitHub
issues, triage labels, and domain docs. Delete them if the project does not use
the workflow.
