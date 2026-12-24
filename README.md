# Dotfiles

## Usage

1. Clone this repository. On a fresh Windows, install [Scoop](https://scoop.sh) and run `scoop install git` first.

   ```shell
   git clone https://github.com/genskyff/dotfiles.git
   cd dotfiles
   ```

2. Run the `setup` script to install necessary packages and configure settings.

   - Windows

     ```shell
     .\setup.ps1
     ```

   - macOS / Arch / Debian

     ```shell
     ./setup.sh
     ```

Local Git settings go in `mise.local.toml`, as `git_extra` and `gitignore_extra` under `[vars]`.

## Non-interactive

The `setup` script asks before changing the default shell and before applying config files. Set the matching variable to `1` or `true` to answer yes; any other value, including empty, answers no.

Leave it unset to be asked — with no terminal to ask on, unset answers no.

- `DF_CONFIG` — apply config files
- `DF_FISH` — change the default shell to fish (macOS and Linux only)

## Setup

- Windows

  ```shell
  $env:DF_CONFIG=1; .\setup.ps1
  ```

- macOS / Arch / Debian

  ```shell
  DF_CONFIG=1 DF_FISH=1 ./setup.sh
  ```

## Re-apply

After making changes to the dotfiles, re-apply them using the following commands:

```shell
mise dot diff
mise dot apply -y
```
