{
  description = "AshImpl's NixOS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    matugen = {
      url = "github:InioX/Matugen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    lanzaboote = {
      url = "github:nix-community/lanzaboote/v1.1.0";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rust-overlay.follows = "rust-overlay";
    };

    # claude-code = {
    #   url = "github:sadjow/claude-code-nix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    #
    # codex = {
    #   url = "github:sadjow/codex-cli-nix";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    #
    # opencode = {
    #   url = "github:anomalyco/opencode/v2";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    #
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    luciole = {
      url = "github:noctalia-dev/luciole";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    umbriel = {
      url = "github:noctalia-dev/umbriel";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia-greeter = {
      url = "github:noctalia-dev/noctalia-greeter";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  # One entry per machine, named after its hostname so `nixos-rebuild --flake .`
  # picks it automatically. Each machine's hardware config is read from its own
  # /etc/nixos/hardware-configuration.nix (rebuild with --impure).
  # Add ./secureboot.nix to a machine's modules to opt in to Lanzaboote.
  outputs = inputs@{ self, nixpkgs, ...}: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = {
        inherit inputs;
      };

      modules = [
        ./configuration.nix
        ./secureboot.nix # dual-boot with Windows: anti-cheat needs Secure Boot
      ];
    };

    # Example machine without Secure Boot:
    # nixosConfigurations.laptop = nixpkgs.lib.nixosSystem {
    #   system = "x86_64-linux";
    #   specialArgs = { inherit inputs; };
    #   modules = [
    #     ./configuration.nix
    #     { networking.hostName = "laptop"; }
    #   ];
    # };
  };
}
