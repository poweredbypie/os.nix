{
  lib,
  pkgs,
  config,
  ...
}:
{
  programs.swaylock = {
    enable = true;
    settings = {
      image = "${config.pie.background}";
      show-failed-attempts = true;
      show-keyboard-layout = true;
      indicator-idle-visible = true;
    };
  };

  services.swayidle = {
    enable = true;
    events = {
      # Lock session before sleeping
      "before-sleep" = "${pkgs.swaylock}/bin/swaylock -f";
    };
    timeouts = [
      # 3 minutes - lock
      {
        timeout = 180;
        command = "${pkgs.swaylock}/bin/swaylock -f";
      }
      # 5 minutes - sleep
      {
        timeout = 300;
        command = "${pkgs.systemd}/bin/systemctl suspend";
      }
    ];
  };

  # steal https://github.com/lem0nbleach/nixos-config/commit/07ab38172ead5c0e534e1f1f94d546d33cf3d49c
  systemd.user.services.kill-printd = {
    Unit = {
      Description = "Kill fprintd before sleep";
      Before = [ "sleep.target" ];
    };

    Service = {
      Type = "oneshot";
      ExecStart = "${lib.getExe pkgs.killall} fprintd";
    };

    Install = {
      WantedBy = [ "sleep.target" ];
    };
  };

  wayland.windowManager.sway.config.window.commands = [
    {
      criteria = {
        class = ".*";
      };
      command = "inhibit_idle fullscreen";
    }
    {
      criteria = {
        app_id = ".*";
      };
      command = "inhibit_idle fullscreen";
    }
  ];
}
