{ config, lib, pkgs, ... }:

let
  try = pkgs.stdenvNoCC.mkDerivation (finalAttrs: {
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
in
{
  options.programs.try.enable = lib.mkEnableOption "try, a project directory jumper";

  config = lib.mkIf config.programs.try.enable {
    home.packages = [ try ];

    programs.fish.interactiveShellInit = lib.mkIf config.programs.fish.enable ''
      ${lib.getExe try} --init fish | source
    '';
  };
}
