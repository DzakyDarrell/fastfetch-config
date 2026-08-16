# fastfetch-config

My personal [fastfetch](https://github.com/fastfetch-cli/fastfetch) configuration.

![screenshot](screenshot.png)

## Contents

| File               | Description                                  |
|--------------------|-----------------------------------------------|
| `config.jsonc`     | Main fastfetch configuration                 |
| `logo.png`         | Custom logo (image mode)                     |
| `logo_color.png`   | Custom logo (color variant)                  |
| `logo_ascii.txt`   | Custom ASCII-art logo                        |
| `install.sh`       | Installer script (see below)                 |

## Install

```bash
git clone git@github.com:DzakyDarrell/fastfetch-config.git
cd fastfetch-config
./install.sh
```

The script backs up any existing `~/.config/fastfetch/config.jsonc` or `config.json`
(renaming them to `.bak`), then copies this repo's `config.jsonc` and logo files into
`~/.config/fastfetch/`.

## Manual install

If you'd rather do it by hand:

```bash
mkdir -p ~/.config/fastfetch
cp config.jsonc logo.png logo_color.png logo_ascii.txt ~/.config/fastfetch/
```

## License

Feel free to use or modify this config for your own setup.
