{
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs:
    inputs.flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import inputs.nixpkgs {
          inherit system;
          config.allowUnfree = true;
        };
      in {
        devShell = pkgs.mkShell {
          buildInputs = [
            pkgs.vagrant
          ];

          shellHook = ''
            echo "✅ Vagrant installation successful"
            # Helpful tips:
            # export VAGRANT_DISABLE_STRICT_DEPENDENCY_ENFORCEMENT=1
            vagrant plugin install vagrant-cachier
            vagrant plugin install vagrant-disksize
            export VAGRANT_EXPERIMENTAL=disks
          '';
        };
      }
    );
}