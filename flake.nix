{
  description = "Sonic-Piper a Nix flake and Ruby module for using Piper-TTS";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs";
  };

  outputs = {nixpkgs, ...}: let
    # credit to: https://ayats.org/blog/no-flake-utils
    forAllSystems = function:
      nixpkgs.lib.genAttrs [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ] (
        system:
          function (import nixpkgs {
            inherit system;
          })
      );

    python = pkgs: let
      py = pkgs.python3Packages;
      deps = py.requiredPythonModules pkgs.piper-tts.propagatedBuildInputs;
      allLibs = [pkgs.piper-tts] ++ deps;
      pythonPath = pkgs.lib.makeSearchPath py.python.sitePackages allLibs;
    in
      pkgs.symlinkJoin {
        name = "python3-piper";
        paths = [py.python];
        nativeBuildInputs = [pkgs.makeWrapper];
        postBuild = ''
          wrapProgram $out/bin/python3 \
            --prefix PYTHONPATH : "${pythonPath}"
        '';
      };

    packages = pkgs: [
      (python pkgs)
      pkgs.piper-tts
      pkgs.ruby
    ];

    sonic-piper = pkgs:
      pkgs.writeShellApplication {
        name = "sonic-piper";
        runtimeInputs = packages pkgs;
        text = ''
          ruby ${./sonic-piper.rb} "$@"
        '';
      };
  in {
    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShell {
        packages = packages pkgs;
      };
    });

    apps = forAllSystems (pkgs: {
      default = {
        type = "app";
        program = "${sonic-piper pkgs}/bin/sonic-piper";
      };
    });

    formatter = forAllSystems (pkgs: pkgs.alejandra);
  };
}
