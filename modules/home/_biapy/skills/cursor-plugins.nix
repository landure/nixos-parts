/**
  # Cursor Plugins

  Install selected skills from Cursor's curated plugin collection.

  ## 🛠️ Tech Stack

  - [Cursor Plugins @ GitHub](https://github.com/cursor/plugins).
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib.modules) mkIf;
  inherit (lib.options) mkEnableOption mkOption mkPackageOption;
  inherit (lib.types) enum listOf;

  cfg = config.biapy.skills.cursor-plugins;

  inherit (cfg) package;

  skills = {
    add-dictation = "grok-voice/skills/add-dictation";
    add-read-aloud = "grok-voice/skills/add-read-aloud";
    add-voice = "grok-voice/skills/add-voice";
    advisor = "advisor/skills/advisor";
    architect = "pstack/skills/architect";
    arena = "pstack/skills/arena";
    automate-me = "pstack/skills/automate-me";
    benchmark-checklist = "pstack/skills/benchmark-checklist";
    blast-radius = "pstack/skills/blast-radius";
    bro = "pstack/skills/bro";
    build-figma = "dyl-stack/skills/build-figma";
    cancel-ralph = "ralph-loop/skills/cancel-ralph";
    check-agent-compatibility = "agent-compatibility/skills/check-agent-compatibility";
    check-compiler-errors = "cursor-team-kit/skills/check-compiler-errors";
    cli-for-agents = "cli-for-agent/skills/cli-for-agents";
    continual-learning = "continual-learning/skills/continual-learning";
    control-cli = "cursor-team-kit/skills/control-cli";
    control-ui = "cursor-team-kit/skills/control-ui";
    correct = "pstack/skills/correct";
    create-formal-verification-skill = "pstack/skills/create-formal-verification-skill";
    create-learning-path = "teaching/skills/create-learning-path";
    create-plugin-scaffold = "create-plugin/skills/create-plugin-scaffold";
    create-verification-skill = "pstack/skills/create-verification-skill";
    cursor-sdk = "cursor-sdk/skills/cursor-sdk";
    debug-voice = "grok-voice/skills/debug-voice";
    deslop = "cursor-team-kit/skills/deslop";
    docs-canvas = "docs-canvas/skills/docs-canvas";
    dyl-mode = "dyl-stack/skills/dyl-mode";
    dyl-ready-pr = "dyl-stack/skills/dyl-ready-pr";
    dyl-review = "dyl-stack/skills/dyl-review";
    figure-it-out = "pstack/skills/figure-it-out";
    fix-ci = "cursor-team-kit/skills/fix-ci";
    fix-merge-conflicts = "cursor-team-kit/skills/fix-merge-conflicts";
    get-pr-comments = "cursor-team-kit/skills/get-pr-comments";
    google-docs = "third_party/google-docs/skills/google-docs";
    google-drive = "third_party/google-drive/skills/google-drive";
    google-sheets = "third_party/google-sheets/skills/google-sheets";
    google-slides = "third_party/google-slides/skills/google-slides";
    how = "pstack/skills/how";
    in-your-own-words = "pstack/skills/in-your-own-words";
    interrogate = "pstack/skills/interrogate";
    ketchup = "pstack/skills/ketchup";
    ketchup-video = "pstack/skills/ketchup-video";
    loop-on-ci = "cursor-team-kit/skills/loop-on-ci";
    maintain-formal-verification-skill = "pstack/skills/maintain-formal-verification-skill";
    maintain-verification-skill = "pstack/skills/maintain-verification-skill";
    make-bot-ui = "pstack/skills/make-bot-ui";
    make-pr-easy-to-review = "cursor-team-kit/skills/make-pr-easy-to-review";
    new-branch-and-pr = "cursor-team-kit/skills/new-branch-and-pr";
    no-comments = "pstack/skills/no-comments";
    orchestrate = "orchestrate/skills/orchestrate";
    origin-api = "origin-apps/skills/origin-api";
    port-github-app-to-origin = "origin-apps/skills/port-github-app-to-origin";
    poteto-help = "pstack/skills/poteto-help";
    poteto-mode = "pstack/skills/poteto-mode";
    pr-review-canvas = "cursor-team-kit/skills/pr-review-canvas";
    principle-attack-the-premise = "pstack/skills/principle-attack-the-premise";
    principle-boundary-discipline = "pstack/skills/principle-boundary-discipline";
    principle-build-the-lever = "pstack/skills/principle-build-the-lever";
    principle-encode-lessons-in-structure = "pstack/skills/principle-encode-lessons-in-structure";
    principle-exhaust-the-design-space = "pstack/skills/principle-exhaust-the-design-space";
    principle-experience-first = "pstack/skills/principle-experience-first";
    principle-explain-the-number = "pstack/skills/principle-explain-the-number";
    principle-fix-root-causes = "pstack/skills/principle-fix-root-causes";
    principle-foundational-thinking = "pstack/skills/principle-foundational-thinking";
    principle-guard-the-context-window = "pstack/skills/principle-guard-the-context-window";
    principle-laziness-protocol = "pstack/skills/principle-laziness-protocol";
    principle-make-operations-idempotent = "pstack/skills/principle-make-operations-idempotent";
    principle-migrate-callers-then-delete-legacy-apis = "pstack/skills/principle-migrate-callers-then-delete-legacy-apis";
    principle-minimize-reader-load = "pstack/skills/principle-minimize-reader-load";
    principle-model-the-domain = "pstack/skills/principle-model-the-domain";
    principle-never-block-on-the-human = "pstack/skills/principle-never-block-on-the-human";
    principle-outcome-oriented-execution = "pstack/skills/principle-outcome-oriented-execution";
    principle-prove-it-works = "pstack/skills/principle-prove-it-works";
    principle-redesign-from-first-principles = "pstack/skills/principle-redesign-from-first-principles";
    principle-separate-before-serializing-shared-state = "pstack/skills/principle-separate-before-serializing-shared-state";
    principle-sequence-verifiable-units = "pstack/skills/principle-sequence-verifiable-units";
    principle-subtract-before-you-add = "pstack/skills/principle-subtract-before-you-add";
    principle-test-behavior-not-implementation = "pstack/skills/principle-test-behavior-not-implementation";
    principle-the-algorithm = "dyl-stack/skills/principle-the-algorithm";
    principle-type-system-discipline = "pstack/skills/principle-type-system-discipline";
    ralph-loop = "ralph-loop/skills/ralph-loop";
    ralph-loop-help = "ralph-loop/skills/ralph-loop-help";
    recall = "pstack/skills/recall";
    reflect = "pstack/skills/reflect";
    reframe = "pstack/skills/reframe";
    reproduce-and-fix-issues = "pstack/automations/benny/skills/reproduce-and-fix-issues";
    review-and-ship = "cursor-team-kit/skills/review-and-ship";
    review-plugin-submission = "create-plugin/skills/review-plugin-submission";
    run-learning-retrospective = "teaching/skills/run-learning-retrospective";
    run-smoke-tests = "cursor-team-kit/skills/run-smoke-tests";
    setup-benny = "pstack/automations/benny/skills/setup-benny";
    setup-pstack = "pstack/skills/setup-pstack";
    sharpen = "pstack/skills/sharpen";
    show-me-your-work = "pstack/skills/show-me-your-work";
    statechart = "pstack/skills/statechart";
    swarm = "pstack/skills/swarm";
    tailscale-setup = "third_party/tailscale/skills/tailscale-setup";
    tdd = "pstack/skills/tdd";
    teach = "pstack/skills/teach";
    technical-writing = "pstack/skills/technical-writing";
    thermo-nuclear-code-quality-review = "thermos/skills/thermo-nuclear-code-quality-review";
    thermo-nuclear-review = "thermos/skills/thermo-nuclear-review";
    thermos = "thermos/skills/thermos";
    triage-issue-reports = "pstack/automations/benny/skills/triage-issue-reports";
    typescript-best-practices = "pstack/skills/typescript-best-practices";
    unslop = "pstack/skills/unslop";
    verify-this = "cursor-team-kit/skills/verify-this";
    weekly-review = "cursor-team-kit/skills/weekly-review";
    what-did-i-get-done = "cursor-team-kit/skills/what-did-i-get-done";
    why = "pstack/skills/why";
    workflow-from-chats = "cursor-team-kit/skills/workflow-from-chats";
    x-api-mcp-guide = "third_party/x/skills/x-api-mcp-guide";
    x-money-guide = "third_party/x-money/skills/x-money-guide";
  };
in
{
  options.biapy.skills.cursor-plugins = {
    enable = mkEnableOption "Cursor agent skills";

    package = mkPackageOption pkgs.biapy-parts "cursor-plugins" { };

    skills = mkOption {
      type = listOf (enum (builtins.attrNames skills));
      default = [
        "check-compiler-errors"
        "continual-learning"
        "create-plugin-scaffold"
        "deslop"
        "fix-ci"
        "fix-merge-conflicts"
        "get-pr-comments"
        "make-pr-easy-to-review"
        "review-and-ship"
        "run-smoke-tests"
      ];
      description = "The Cursor plugin skills to install.";
      example = [
        "deslop"
        "fix-ci"
      ];
    };
  };

  config = mkIf cfg.enable {
    biapy.ai.skills.skills = builtins.listToAttrs (
      map (name: {
        inherit name;
        value = "${package}/share/skills/${name}";
      }) cfg.skills
    );
  };
}
