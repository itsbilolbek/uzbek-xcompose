{ config, pkgs, ... }:
{
  home.keyboard.options = [ "compose:rctrl" ];

  home.sessionVariables = {
    GTK_IM_MODULE = "compose";
    QT_IM_MODULE = "compose";
    XCOMPOSEFILE = "${config.home.homeDirectory}/.XCompose";
  };

  home.file.".XCompose".text = ''
    <Multi_key> <u> <z> : "🇺🇿"  # Note that not every application supports it
    <Multi_key> <grave> : "ʼ"  # Tutuq belgisi

    # <Multi_key> <apostrophe> : "ʻ"  # Okina as in oʻ va gʻ. Omitted, as to not cause confusion. The use of the keys below is preferred.
    <Multi_key> <O> : "Oʻ"
    <Multi_key> <o> : "oʻ"
    <Multi_key> <G> : "Gʻ"
    <Multi_key> <g> : "gʻ"

    # New proposed alphabet as of 2023
    <Multi_key> <S> : "Ş"
    <Multi_key> <s> : "ş"
    <Multi_key> <C> : "Ç"
    <Multi_key> <c> : "ç"
    <Multi_key> <asciitilde> <O> : "Õ"
    <Multi_key> <asciitilde> <o> : "õ"
    <Multi_key> <asciitilde> <G> : "Ğ"
    <Multi_key> <asciitilde> <g> : "ğ"
    <Multi_key> <asciitilde> <N> : "Ñ"
    <Multi_key> <asciitilde> <n> : "ñ"

    <Multi_key> <less> <less>          : "«"
    <Multi_key> <greater> <greater>    : "»"
    <Multi_key> <less> <quotedbl>      : "“"  # Left Double (Open)
    <Multi_key> <greater> <quotedbl>   : "”"  # Right Double (Close)
    <Multi_key> <comma> <quotedbl>     : "„"  # Low Double (German/Uzbek style)
    <Multi_key> <less> <apostrophe>    : "‘"  # Left Single (Open)
    <Multi_key> <greater> <apostrophe> : "’"  # Right Single (Close)
    <Multi_key> <comma> <apostrophe>   : "‚"  # Low Single
  '';
}
