{ config, pkgs, pkgs-unstable, ... }:
let
  piAgent = pkgs.writeShellScriptBin "pi" ''
    export PI_CODING_AGENT_DIR="$HOME/.pi/agent"
    export PI_OFFLINE=true
    export PATH="${pkgs.lib.makeBinPath [ pkgs.python3 ]}:$PATH"
    exec ${pkgs-unstable.pi-coding-agent}/bin/pi "$@"
  '';
in
{
  home.packages = [ piAgent ];

  home.file.".pi/agent" = {
    source = ./pi;
    recursive = true;
  };

  home.file.".pi/agent/sessions".source = config.lib.file.mkOutOfStoreSymlink "/persist/.pi/sessions";
  home.file.".pi/agent/auth.json".source = config.lib.file.mkOutOfStoreSymlink "/persist/.pi/auth.json";
  home.file.".pi/agent/settings.json".source = config.lib.file.mkOutOfStoreSymlink "/persist/.pi/settings.json";
  home.file.".pi/agent/jira.json".source = config.lib.file.mkOutOfStoreSymlink "/persist/.pi/jira.json";
  home.file.".pi/agent/config/extensions/subagents/overrides".source =
    config.lib.file.mkOutOfStoreSymlink "/persist/.pi/config/extensions/subagents/overrides";
}
