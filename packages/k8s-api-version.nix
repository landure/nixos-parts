{
  gum,
  kubecolor,
  skim,
  writeShellApplication,
}:
writeShellApplication {
  name = "k8s-api-version";
  runtimeInputs = [
    gum
    kubecolor
    skim
  ];
  text = builtins.readFile ../chezmoi-dot-files/private_dot_local/bin/k8s-api-version.sh;
}
