{
  description = "XCompose keys to conveniently type uzbek characters";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
  };

  outputs = { self, nixpkgs }: {
    homeManagerModules.default = import ./uzbek-xcompose.nix;
    homeManagerModules.uzbek-xcompose = import ./uzbek-xcompose.nix;
  };
}
