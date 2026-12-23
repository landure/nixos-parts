{
  gum,
  kubecolor,
  skim,
  writeShellApplication,
}:
writeShellApplication {
  name = "k8-api-versions";
  runtimeInputs = [
    gum
    kubecolor
    skim
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/k8-api-versions.sh;
}
