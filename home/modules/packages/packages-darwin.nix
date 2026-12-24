{
  pkgs,
  pkgsUnstable,
  lib,
  ...
}:
{
  home.packages = lib.optionals pkgs.stdenv.isDarwin (with pkgs; [
    pkgsUnstable.opencode
    pkgsUnstable.pi-coding-agent
    pkgsUnstable.vscode

    docker
    docker-compose
    colima

    utm
  ]);
}
