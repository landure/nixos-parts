/**
  # dpad package build check

  Ensures the `dpad` package evaluates and builds.
*/
{
  perSystem =
    { config, ... }:
    {
      checks."packages.dpad" = config.packages.dpad;
    };
}
