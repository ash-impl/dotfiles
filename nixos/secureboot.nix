# Secure Boot via Lanzaboote. Opt-in per host: add ./secureboot.nix to that
# host's modules in flake.nix. Needed on dual-boot machines where Windows
# anti-cheat requires Secure Boot.
#
# New host setup: `sudo sbctl create-keys` before the first rebuild, then put
# the firmware in Setup Mode, `sudo sbctl enroll-keys --microsoft`, and enable
# Secure Boot.
{ inputs, lib, pkgs, ... }:

{
  imports = [ inputs.lanzaboote.nixosModules.lanzaboote ];

  # Lanzaboote replaces systemd-boot (it still honours configurationLimit).
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };

  environment.systemPackages = [ pkgs.sbctl ];
}
