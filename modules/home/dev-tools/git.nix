{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.pie.home.dev-tools.git;
in
{
  options.pie.home.dev-tools.git = {
    enable = lib.mkEnableOption "Whether to enable Git configuration.";
  };

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;
      lfs.enable = true;
      package = pkgs.gitMinimal;

      includes = [
        {
          condition = "gitdir:~/src/";
          contents = {
            user.name = "PoweredByPie";
            user.email = "poweredbypie@users.noreply.github.com";
          };
        }
      ]
      ++ (lib.optional config.pie.secrets.enable {
        condition = "gitdir:~/src/irl/";
        path = config.sops.secrets.git-irl.path;
      });

      settings = {
        alias = {
          a = "add";
          # TODO: I don't know how hacky this is but it doesn't look good
          # "Add and commit"
          ac = "!git add . && git commit";
          # "Add and commit (fix)"
          acf = "!git add . && git commit --amend";
          c = "commit";
          # "Commit fix"
          cf = "commit --amend";
          d = "diff";
          ds = "diff --staged";
          l = "log";
          p = "push";
          r = "rebase -i";
          s = "status";
        };
        init.defaultBranch = "main";
      };
    };
  };
}
