{ inputs, lib, pkgs, customPackages, ... }:

{
  programs.umbriel.enable = true;

  environment.systemPackages = [
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  # FileManager1 D-Bus integration
  services.dbus.packages = [
    inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.portal = {
    enable = true;

    extraPortals = [
      inputs.luciole.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];

    config = {
      # System-wide file chooser preference
      common."org.freedesktop.impl.portal.FileChooser" = [
        "luciole"
      ];

      # Umbriel-specific portal configuration
      umbriel = {
        "org.freedesktop.impl.portal.FileChooser" = lib.mkForce [
          "luciole"
        ];

        "org.freedesktop.impl.portal.ScreenCast" = [
          "umbriel"
        ];

        "org.freedesktop.impl.portal.Screenshot" = [
          "umbriel"
        ];
      };
    };
  };

  nix.settings = {
    extra-substituters = [
      "https://umbriel.cachix.org"
    ];

    extra-trusted-public-keys = [
      "umbriel.cachix.org-1:JfNq/2yg2S6D6z4Z2dVSZrZlDPQTKtexB6GAVLD98nw="
    ];
  };
}
