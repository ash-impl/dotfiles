# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs, lib, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      /etc/nixos/hardware-configuration.nix
      inputs.noctalia.nixosModules.default
      inputs.luciole.nixosModules.default
      inputs.umbriel.nixosModules.default
      inputs.noctalia-greeter.nixosModules.default
      inputs.nix-index-database.nixosModules.nix-index
    ];

  # Bootloader. Hosts that need Secure Boot add ./secureboot.nix (Lanzaboote).
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.kernelPackages = pkgs.linuxPackages_latest;

  networking.hostName = lib.mkDefault "nixos"; # Define your hostname (overridable per host in flake.nix).
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "America/New_York";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  
  # The noctalia-greeter module sets the greetd command.
  services.greetd = {
    enable = true;
    settings.default_session.user = "greeter";
  };

  # Login screen with a session picker. Without session.default, it opens
  # the last session used.
  services.displayManager.noctalia-greeter = {
    enable = true;
    passwordless-sync-users = [ "ashimpl" ]; # Noctalia syncs without a password prompt
    settings.keyboard.layout = "us";
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."ashimpl" = {
    isNormalUser = true;
    description = "ashimpl";
    extraGroups = [ "networkmanager" "wheel" "plugdev" ];
  };
  
  users.groups.plugdev = {};

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.niri.enable = true;
  programs.nix-ld.enable = true;

  # Run downloaded AppImages (e.g. T3 Code desktop) directly: binfmt routes them
  # through appimage-run, whose FHS env provides Electron's libs (gtk3, nss, mesa, libstdc++...).
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # D-Bus Secret Service keyring (used by pass-cli, browsers, etc.).
  # The niri module enables this too, but be explicit so it doesn't depend on that.
  # greetd reuses the `login` PAM stack, so the keyring unlocks with your login password.
  services.gnome.gnome-keyring.enable = true;

  # Drives, trash, network shares and phones in Nautilus.
  services.gvfs.enable = true;    # GIO virtual filesystem backends used by Nautilus
  services.udisks2.enable = true; # disk detection and mounting without root
  boot.supportedFilesystems.ntfs = true; # mount the Windows (NTFS) partitions

  # Show the Linux partitions in Nautilus's sidebar (gvfs hides boot-time mounts by default).
  # x-gvfs-* options are only read by gvfs; mount ignores them.
  fileSystems."/".options = [ "x-gvfs-show" "x-gvfs-name=NixOS" ];
  fileSystems."/home".options = [ "x-gvfs-show" "x-gvfs-name=Home%20(Linux)" ];

  programs.dconf.enable = true;

  # Automatically load project dev envs.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  # `nh os switch --impure` rebuilds this flake and lists changed packages.
  programs.nh = {
    enable = true;
    flake = "/home/ashimpl/dotfiles/nixos";
    clean = {
      enable = true;
      extraArgs = "--keep-since 7d --keep 3";
    };
  };

  # `, <program>` runs a program from nixpkgs without installing it. Unknown
  # commands in zsh print the package that provides them.
  programs.nix-index-database.comma.enable = true;

  programs.noctalia = {
    enable = true;
    recommendedServices.enable = true;
  };

  # File manager, bound to Super+E.
  programs.luciole.enable = true;

  # Wayland compositor, a second login session next to niri.
  programs.umbriel.enable = true;

  programs.dconf.profiles.user.databases = [
    {
      settings = {
        "org/gnome/desktop/interface" = {
          color-scheme = "prefer-dark";
          gtk-theme = "Adwaita-dark";
          icon-theme = "Papirus-Dark";
          monospace-font-name = "JetBrainsMono Nerd Font 11";
        };
      };
    }
  ];

  users.users.ashimpl.shell = pkgs.zsh;
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    # General tools
    atuin
    bluetui
    firefox
    google-chrome
    inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.default
    inputs.matugen.packages.${pkgs.stdenv.hostPlatform.system}.default
    gnome-themes-extra
    greetd
    gtk3
    librewolf
    libusb1
    nautilus
    papirus-icon-theme
    pavucontrol
    starship
    stow
    webkitgtk_4_1

    # General Dev tools
    btop
    bat
    clang
    cmake
    coreutils
    curl
    eza
    fd
    fzf
    gcc
    gdb
    glibc
    git
    gnumake
    jq
    tree-sitter
    jujutsu
    difftastic
    just
    libcxx
    pandoc
    pkg-config
    ripgrep
    shellcheck
    sqlite
    tree
    typst
    unzip
    wget
    zellij
    zip
    zoxide
    zsh
  
    # Editors and terminal
    ghostty
    zed-editor

    # Desktop utils. Noctalia is the bar, launcher, notifications, lock screen and idle manager.
    playerctl
    xwayland-satellite
    xwayland # Umbriel starts Xwayland itself
    wl-clipboard
    grim
    slurp

    # Language servers
    nixd
    typescript-language-server
    vscode-langservers-extracted
  ];

  environment.sessionVariables = {
    GTK_THEME = "Adwaita-dark";
    # Store pass-cli's local key in gnome-keyring (Secret Service) instead of the
    # kernel keyutils keyring, which denies access in this session.
    PROTON_PASS_LINUX_KEYRING = "dbus";
    PATH = [ "$HOME/.local/bin" "$HOME/.config/emacs/bin" "$HOME/.cargo/bin"];
  };

  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [ 
      xdg-desktop-portal-gtk
      xdg-desktop-portal-gnome
    ];
    config.niri = {
      default = [ "gnome" "gtk" ];
      # Force the file chooser to use the GTK portal backend
      "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
    };
  };


  fonts = {
    packages = with pkgs; [
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
      font-awesome
    ];

    fontconfig.defaultFonts.monospace = [
      "JetBrainsMono Nerd Font"
      "Symbols Nerd Font Mono"
    ];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  nixpkgs.overlays = [
    (final: prev:
      let nvimPkgs = inputs.nixpkgs-neovim.legacyPackages.${prev.stdenv.hostPlatform.system};
      in { inherit (nvimPkgs) neovim-unwrapped wrapNeovim; })
  ];

  programs.neovim.enable = true;

  # List services that you want to enable:

  services.emacs = {
    enable = true;
    defaultEditor = true;
    startWithGraphical = true;
    package = (pkgs.emacsPackagesFor pkgs.emacs-pgtk).emacsWithPackages (epkgs: [
      epkgs.vterm
      epkgs.treesit-grammars.with-all-grammars
    ]);
  };

  # OpenSSH server: off until remote access is needed. When enabling, use
  # key-only auth (add the key and test it before disabling passwords):
  # services.openssh = {
  #   enable = true;
  #   settings = {
  #     PasswordAuthentication = false;
  #     KbdInteractiveAuthentication = false;
  #     PermitRootLogin = "no";
  #   };
  # };
  # users.users.ashimpl.openssh.authorizedKeys.keys = [ "ssh-ed25519 AAAA... user@host" ];
  services.openssh.enable = false;

  # Tailscale. First run: `sudo tailscale up` and log in via the printed URL.
  services.tailscale = {
    enable = true;
    openFirewall = true; # UDP 41641 for direct (non-DERP) connections
  };
  # Make tailscaled manage nftables rules directly instead of guessing.
  systemd.services.tailscaled.serviceConfig.Environment = [
    "TS_DEBUG_FIREWALL_MODE=nftables"
  ];

  services.playerctld.enable = true;
  
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    pulse.enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
  };

  # ZSA voyager flashing requirements
  services.udev.extraRules = ''
  # ZSA keyboards
  KERNEL=="hidraw*", ATTRS{idVendor}=="16c0", MODE="0664", GROUP="plugdev"
  KERNEL=="hidraw*", ATTRS{idVendor}=="3297", MODE="0664", GROUP="plugdev"

  SUBSYSTEM=="usb", ATTR{idVendor}=="3297", GROUP="plugdev"

  # Voyager
  SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE:="0666", SYMLINK+="ignition_dfu", GROUP="plugdev"
  SUBSYSTEMS=="usb", ATTRS{idVendor}=="3297", MODE="0666", GROUP="plugdev"
'';

  # Firewall uses the nftables backend instead of legacy iptables.
  networking.nftables.enable = true;
  # Trust traffic arriving over the tailnet; access is governed by Tailscale ACLs.
  networking.firewall.trustedInterfaces = [ config.services.tailscale.interfaceName ];

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?
}
