{
  pkgs,
  lib,
  config,
  ...
}: {
  options = {
    terminal.enable = lib.mkEnableOption "enables terminal module";
  };

  config = lib.mkIf config.terminal.enable {
    environment.systemPackages = with pkgs; [
      zoxide
      colorls
      fzf
      bat
      lf
      ranger
      pistol
    ];
  };

  programs.yazi = {
    enable = true;
    plugins = with pkgs.yaziPlugins; {
      smart-enter.package = smart-enter;
      ouch.package = ouch;
    };
  };
}
