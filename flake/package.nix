{
  perSystem = {pkgs, ...}: let
    wg-netns = pkgs.python3Packages.buildPythonApplication {
      pname = "wg-netns";
      version = "2.3.7";
      pyproject = true;

      build-system = [pkgs.python3Packages.uv-build];

      dependencies = with pkgs.python3Packages; [pyyaml];

      src = ../.;

      meta.mainProgram = "wg-netns";
    };
  in {
    packages = {
      inherit wg-netns;
      default = wg-netns;
    };
  };
}
