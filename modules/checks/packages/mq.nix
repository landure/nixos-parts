/**
  # mq package build check

  Ensures the `mq` package evaluates and builds.
*/
{
  perSystem =
    { config, ... }:
    {
      checks."packages.mq" = config.packages.mq;
    };
}
