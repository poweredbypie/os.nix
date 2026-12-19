{ config, ... }:

{
  services.mako = {
    enable = true;
    settings = {
      anchor = "bottom-left";
      default-timeout = 3000;
      background-color = config.pie.colors.darkest;
      border-color = config.pie.colors.darkest;
    };
  };
}
