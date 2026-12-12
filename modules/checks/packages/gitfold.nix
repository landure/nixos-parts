/**
  # gitfold package build check

  Ensures the `gitfold` package evaluates and builds.
*/
{
  perSystem =
    { config, ... }:
    {
      checks."packages.gitfold" = config.packages.gitfold;
    };
}
