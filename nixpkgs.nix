{ pkgs, inputs, lib, ... }:
let
  inherit ((import inputs.infuse-nix { inherit lib; }).v1) infuse;
  pkgs-nixos-unstable-small = import inputs.nixpkgs-nixos-unstable-small { inherit (pkgs.stdenv.hostPlatform) system; };
  pkgs-framework-laptop-kmod-fix = import inputs.nixpkgs-framework-laptop-kmod-fix { inherit (pkgs.stdenv.hostPlatform) system; };
in
{
  nixpkgs = {
    config.allowUnfree = true;
    overlays = [
      (final: prev: {
        libertinus = infuse prev.libertinus {
          __output.postInstall.__append = "\n" + "rm $out/share/fonts/truetype/LibertinusMath-Regular.ttf";
        };
        lixPackageSets = pkgs-nixos-unstable-small.lixPackageSets;
        linuxPackages_latest = pkgs-framework-laptop-kmod-fix.linuxPackages_latest;
      })
    ];
  };
}
