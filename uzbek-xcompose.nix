{ config, pkgs, ... }:
{
  home.keyboard.options = [ "compose:rctrl" ];

  home.sessionVariables = {
    GTK_IM_MODULE = "compose";
    QT_IM_MODULE = "compose";
    XCOMPOSEFILE = "${config.home.homeDirectory}/.XCompose";
  };

  home.file.".XCompose".text = builtins.readFile ./XCompose;
}
