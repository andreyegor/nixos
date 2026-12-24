{
  pkgs,
  pkgsUnstable,
  ...
}:
{
  home.sessionVariables.JAVA_HOME = pkgs.javaPackages.compiler.temurin-bin.jdk-21.home;

  home.packages = with pkgs; [
    gh
    glab
    xxh
    nixfmt

    gnumake
    pnpm

    sbt
    mill
    gradle
    javaPackages.compiler.temurin-bin.jdk-21
    scala
    scala-cli
    metals

    nodejs_24

    go
    (python3.withPackages (
      ps: with ps; [
        pip
        numpy
        matplotlib
        jupyter
        ipykernel
        pyzmq
        pyyaml
      ]
    ))
    postgresql
    rustc
    cargo
    beam27Packages.elixir

    act

    quarto
    pandoc
    texlive.combined.scheme-full

    micro

    pkgsUnstable.codex

    lowfi
    spotify

    signal-desktop
    telegram-desktop

    discord
    prismlauncher
  ];
}
