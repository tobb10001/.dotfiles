{
  pkgs,
  unstable,
  ...
}:
{
  programs.direnv.enable = true;

  environment.systemPackages = with pkgs; [
    # Shells
    nushell

    # Direct Dependencies
    # Packages that integrate with the shell or shell tools directly.
    delta
    unstable.fzf
    grc # configured for go test
    gum # in some scripts
    starship
    zoxide

    # Shell Tools
    # These are the ones that are inherently for shell environments.
    bat
    eza
    fd
    file
    gnumake
    go-task
    graphviz
    imagemagick
    jless
    jq
    lazygit
    libqalculate
    moreutils # contains sponge
    parallel-full
    pre-commit
    progress
    ripgrep
    socat
    stow
    tldr
    translate-shell
    watchexec
    xmlstarlet
    yq

    # General Tools
    # These are the ones that I use on the shell, because I like
    # to do things there, although their domain isn't bound to the shell.
    borgbackup
    btop
    codex
    dig
    exiftool
    ipcalc
    opencode
    openssl
    pandoc
    pciutils
    sc-im
    traceroute
    usbutils
    yt-dlp
    zip
  ];
}
