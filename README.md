# nixos flake config
**DISCLAIMER**: This is a very scuff configuration. A lot of it is very unstructured and was made as I learned nix. Over time it may get updated (right now it does not build due to me not setting up secrets and instead just not showing the config).

## Hyprland

The Hyprland configuration lives in `home-manager/wm/hyprland.lua` and uses
the native Lua API (the current flake pins Hyprland 0.57.2). Home Manager
appends it to `~/.config/hypr/hyprland.lua` and manages the systemd session
startup/shutdown hooks. Edit the source Lua file rather than the generated file.

After applying the Home Manager configuration, check it with:

```sh
Hyprland --verify-config --config "${XDG_CONFIG_HOME:-$HOME/.config}/hypr/hyprland.lua"
```

Check monitor modes, touchpad gestures, and shortcuts in a running session too.
