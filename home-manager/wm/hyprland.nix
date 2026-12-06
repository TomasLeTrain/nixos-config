{
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    # maaging backgrounds
    awww
    hyprshot
  ];

  wayland.windowManager.hyprland = {
    enable = true;

    configType = "lua";
    package = pkgs.hyprland;
    xwayland.enable = true;

    # Keep Home Manager's systemd session hooks and reload handling.
    extraConfig = builtins.readFile ./hyprland.lua;
  };

  xdg.configFile."hypr/scripts/vpn.sh" = {
    executable = true;

    text = ''
      #!/usr/bin/env bash

      is_active=$(systemctl is-active wg-quick-wg0.service)

      if [[ $is_active == "active" ]]; then
          systemctl stop wg-quick-wg0.service
      else
          systemctl start wg-quick-wg0.service
      fi
    '';
  };
}
