{ config, lib, ... }:

{
  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    includes = lib.optional config.pie.secrets.hasIRLKey config.sops.secrets.ssh-irl.path;
    settings = lib.mkIf config.pie.secrets.enable {
      "Host *" = {
        IdentityFile = config.sops.secrets."ssh/pie".path;
      };
    };
  };
}
