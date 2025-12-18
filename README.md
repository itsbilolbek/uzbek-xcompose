# Uzbek XCompose
Custom Compose Key sequences for typing official and proposed Uzbek Latin characters, plus typography.

## Why this module?
Unlike standard keyboard layouts that use the generic "straight" apostrophe ('), this module uses typographically correct Unicode modifiers:

- U+02BB (ʻ) for the letters Oʻ and Gʻ.

- U+02BC (ʼ) for the Tutuq belgisi (phonetic glottal stop).

Using these specific characters ensures that software treats them as part of the letter/word rather than punctuation, preventing incorrect line breaks and improving search/indexing for Uzbek text.

## Installation (Manual Install)

1. Download the rules file:
```bash
curl -L https://github.com/itsbilolbek/uzbek-xcompose/raw/refs/heads/main/XCompose -o ~/.XCompose
```

2. Enable Compose for GTK and Qt apps: Add these lines to your ~/.profile or ~/.bashrc file:
```bash
export GTK_IM_MODULE=compose
export QT_IM_MODULE=compose
export XCOMPOSEFILE="$HOME/.XCompose"
```

3. Set your Compose Key: You must choose a physical key to act as the "trigger." To set it to Right Control. Go to **Settings → Keyboard → Layouts → Options → Position of Compose Key**.

Alternatively, you can install it via installation script: `./install.sh`.

## Installation (Home Manager)
1. Add to your `flake.nix` inputs:
```nix
{
  inputs = {
    # ... your other inputs
    uzbek-xcompose.url = "github:itsbilolbek/uzbek-xcompose";
  };
}
```

2. Add to your Home Manager modules in `flake.nix`:

```nix
{
  outputs = { nixpkgs, home-manager, uzbek-xcompose }:
  {
    homeConfigurations."Your-username" = home-manager.lib.homeManagerConfiguration {
      modules = [
        # Your other modules
        inputs.uzbek-xcompose.homeManagerModules.default
      ];
    };
  };
}
```

## Shortcuts (Compose Key = Right Control)
| Characters | Sequence | Result |
| :--- | :--- | :--- |
| **Tutuq belgisi** | `R-Ctrl` + ` | ʼ |
| **Okina letter** | `R-Ctrl` + `o` / `O` | oʻ / Oʻ |
| **Okina letter** | `R-Ctrl` + `g` / `G` | gʻ / Gʻ |
| **New Latin alphabet** | `R-Ctrl` + `~` + `o` / `g` / `n` | õ / ğ / ñ |
| **Letters with Cedilla** | `R-Ctrl` + `c`/`s` | ç / ş |
| **Left double quote** | `R-Ctrl` + `<` + `"` | “ |
| **Right double quote** | `R-Ctrl` + `>` + `"` | ” |
| **Left single quote** | `R-Ctrl` + `<` + `'` | ‘ |
| **Right single quote** | `R-Ctrl` + `>` + `'` | ’ |
| **Chevron** | `R-Ctrl` + `<` + `<` | « |
| **Uzbekistan flag** | `R-Ctrl` + `u` + `z` | 🇺🇿 |
