{
  config,
  lib,
  pkgs,
  ...
}:
let
  # Upstream publishes a cask with each release but has no Homebrew tap yet.
  freefallCask = pkgs.fetchurl {
    url = "https://github.com/walidboulanouar/freefall/releases/download/v0.3.1/freefall.rb";
    hash = "sha256-7bPOV5TiMP8V9t9SFjAOd1x9hBkbATo93IvdhW6S0lM=";
  };
in
{
  system.activationScripts.homebrew.text = lib.mkBefore ''
    if [ -x "${config.homebrew.prefix}/bin/brew" ]; then
      sudo -u ${lib.escapeShellArg config.homebrew.user} ${pkgs.coreutils}/bin/install -Dm644 \
        ${freefallCask} "${config.homebrew.prefix}/Library/Taps/local/homebrew-freefall/Casks/freefall.rb"
    fi
  '';

  homebrew = {
    enable = true;

    taps = [
      "Sikarugir-App/sikarugir"
      "telepresenceio/telepresence"
    ];

    casks = [
      "bb"
      "local/freefall/freefall"
      "incy"
      "sikarugir"
      "vorssaint"
      "steam"
    ];

    brews = [
      "telepresenceio/telepresence/telepresence-oss"
      {
        name = "ollama";
        start_service = true;
      }
    ];
  };

  programs.zsh.interactiveShellInit = ''
    eval "$(/opt/homebrew/bin/brew shellenv)"
  '';
}
