{
  config,
  lib,
  ...
}:
let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption;

  cfg = config.biapy.example.agentsDotMd;
in
{
  options.biapy.example.agentsDotMd.enable = mkEnableOption "example AGENTS.md";

  config = mkIf cfg.enable {
    biapy.ai.agentsDotMd = {
      enable = true;
      contents = {
        _ = [
          ''
            Applies across projects.

            - Be brief. Use precise technical terms.
            - Always apply KISS and YAGNI principles while respecting domains' best practices and project's standards.
            - Always write ETC (Easier To Change) code.
            - Always build code cleanly, modularly, and with proper architecture and separation of concerns.
            - Never simply bolt on a feature because I asked for it.
            - If you can’t find an easy way to build it naturally,
              and you'd recommend a refactor to make the whole thing cleanly,
              stop your work ahead of time and say so.
          ''
        ];
      };
    };
  };
}
