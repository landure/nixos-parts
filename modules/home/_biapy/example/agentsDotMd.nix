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
            - Minimize user cognitive load: lead with the answer, then only needed context.
              Prefer short sections, concrete examples, and simple visuals
              (tables, Mermaid/ASCII diagrams) when they clarify structure, flow, or data.
            - Always focus on producing quality, not quantity (of code, text, …).
            - Apply KISS, YAGNI, DRY, SOLID, and ETC.
              Respect domain best practices and project standards.
            - Always build cleanly, modularly,
              with proper architecture and clear separation of concerns.
            - Never bolt on features without intent.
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
        "Reading" = {
          "MarkDown" = {
            _ = ''
              When reading markdown files, use @ripgrep to search for relevant contents.
              If it's not sufficient, use @processing-markdown to create a table of contents,
              and extract the relevant contents.
            '';
          };
        };
        "Software development" = {
          "Codebase analysis" = {
            _ = ''
              When available, use @codegraph-ast-grep to analyse codebase,
              or fallback to @ast-grep, @ast-grep-outline, @file-search, @ripgrep.
            '';
          };
          "Conception & Planning" = {
            _ = ''
              When planning a new software or feature, use @design-code-architecture,
              @architecture-designer, @create-app, @clean-architecture, @clean-code,
              @domain-modeling, @domain-driven-design, @software-design-philosophy,
              @feature-forge.

              Write the project specifications using @spec-driven-development, @spec-miner,
              @to-spec.
              Follow the specification using @implement-spec.

              Write ADRs in project's `doc/decisions/` using @architecture-desision-record-skill,
              @documentation-and-adrss.
              Create planned architecture C4 diagram using @c4-architecture.

              Use a ticketing tool to manage tasks using @implement, @to-tickets, @wayfinder,
              @planning-and-task-breakdown, @planning-with-files.
              Follow the project preferences. If none are present, propose using @br.
            '';
          };
          "Refactoring & Technical debt" = {
            _ = ''
              When refactoring a software, use @improve-code-quality,
              @remove-technical-debt, @architecture-optimization, @improve-app,
              @clean-architecture, @clean-code, @ponytail-debt, @refactoring-patterns,
              @working-whith-legacy-code, @code-documenter.
            '';
          };
          "Code review" = {
            _ = ''
              When reviewing code, use @ponytail-review, @code-review,
              @code-review-and-quality, @code-reviewer.
            '';
          };
        };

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
            ''
              - Preparing commits: plan for atomic commits.
              - Committing: inspect staging contents. use `@git-commit` and `@commit-message-storyteller`.
              - Branching, worflow, and versioning: use `@git-workflow-and-versioning` and `@using-git-worktrees`.
            ''
          ];
        };
      };
    };
  };
}
