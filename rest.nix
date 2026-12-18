{ pkgs, ... }:
{
  programs.bat.enable = true;
  programs.btop.enable = true;
  programs.eza.enable = true;
  programs.fastfetch.enable = true;
  programs.fd.enable = true;
  programs.fzf.enable = true;
  programs.jq.enable = true;
  programs.mpv.enable = true;
  programs.pandoc.enable = true;
  programs.ripgrep.enable = true;
  programs.try = {
    enable = true;
    package = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
      pname = "try";
      version = "0.1.0";
      src = pkgs.fetchurl {
        url = "https://github.com/goofansu/try/releases/download/v${finalAttrs.version}/try-aarch64-apple-darwin";
        hash = "sha256-WCtbbiw3EDBMkWrEKYCv0ET+TlERFAEZ42zw3/KLpdA=";
      };
      dontUnpack = true;
      dontFixup = true;
      installPhase = ''
        install -Dm755 "$src" "$out/bin/try"
      '';
      meta = {
        mainProgram = "try";
        platforms = [ "aarch64-darwin" ];
      };
    });
  };
  programs.zoxide.enable = true;

  programs.direnv = {
    enable = true;
    silent = true;
    nix-direnv.enable = true;

    stdlib = ''
      : ''${XDG_CACHE_HOME:=$HOME/.cache}
      declare -A direnv_layout_dirs

      direnv_layout_dir() {
        echo "''${direnv_layout_dirs[$PWD]:=$(
          echo -n "$XDG_CACHE_HOME"/direnv/layouts/
          echo -n "$PWD" | sha1sum | cut -d ' ' -f 1
        )}"
      }
    '';
  };

  programs.atuin = {
    enable = true;
    settings = {
      filter_mode_shell_up_key_binding = "session";
      auto_sync = true;
    };
  };
}
