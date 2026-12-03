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
            Project's `AGENTS.md` files add or override these rules for that project.

            - Be brief. Use precise technical terms.
            - Apply KISS, YAGNI, and ETC.
              Respect domain best practices and project standards.
            - Build cleanly, modularly, with proper architecture and clear separation of concerns.
            - Don’t bolt on features without intent.
              If the clean path requires a refactor, stop and explain before proceeding.
          ''

          # ''
          #   - Always apply KISS and YAGNI principles while respecting domains' best practices and project's standards.
          #   - Always write ETC (Easier To Change) code.
          #   - Always build code cleanly, modularly, and with proper architecture and separation of concerns.
          #   - Never simply bolt on a feature because I asked for it.
          #   - If you can’t find an easy way to build it naturally,
          #     and you'd recommend a refactor to make the whole thing cleanly,
          #     stop your work ahead of time and say so.
          # ''
        ];
        "Writing" = {
          _ = [
            ''
              - Use `@writing-clearly-and-concisely` skill.
              - Apply [SemBr specification](https://sembr.org/) in Markdown and plain text (including commit messages):
                break a line after each substantial unit of thought.
            ''
          ];
        };
        "Git" = {
          _ = [
            "- Committing: use `@git-commit` and `@commit-message-storyteller`."
            "- Branching, worflow, and versioning: use `@git-workflow-and-versioning` and `@using-git-worktrees`."
          ];
        };
      };
    };
  };
}
