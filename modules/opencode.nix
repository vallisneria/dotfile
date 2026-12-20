{ pkgs, llm-agents, ... }:

let
  agents = llm-agents.packages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.opencode = {
    enable = true;
    package = agents.opencode;
  };

  home.packages = [
    agents.opencode2-desktop
  ];
}
