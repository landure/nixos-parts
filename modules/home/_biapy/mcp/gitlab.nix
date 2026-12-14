/**
  # GitLab

  GitLab MCP server for AI agents.

  ## 🛠️ Tech Stack

  - [GitLab MCP server @ GitLab documentation](https://docs.gitlab.com/user/model_context_protocol/mcp_server/).
  - [GitLab MCP server @ GitHub](https://github.com/zereight/gitlab-mcp).

  ## 📝 Documentation

  ### 🏠 Home Manager

  - [programs.mcp @ Home Manager](https://nix-community.github.io/home-manager/options.xhtml#opt-programs.mcp.enable).
  - [programs.mcp.servers.<name>. @ NixOS reference](https://search.nixos.org/options?source=home_manager&query=programs.mcp.servers.%3Cname%3E.).
*/
{
  config,
  lib,
  ...
}:
let

  inherit (lib.modules) mkDefault mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.mcp.gitlab;
in
{
  options.biapy.mcp.gitlab = {
    enable = mkEnableOption "GitLab MCP";
  };

  config = mkIf cfg.enable {
    programs.mcp.servers.gitlab-mcp = {
      type = mkDefault "http";
      url = mkDefault "https://gitlab.com/api/v4/mcp";
      enabled = mkDefault true;
    };
  };
}
