{
  description = "Example";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/3f316d2a50699a78afe5e77ca486ad553169061e";
  outputs = { self, nixpkgs }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    arm = pkgs.pkgsCross.arm-embedded;
  in {
    packages.${system}.default = arm.stdenv.mkDerivation {
      name = "my-project";
      src = ./.;
      installPhase = ''
        make install PREFIX=$out
      '';
    };

    devShells.${system}.default = pkgs.mkShell {
      nativeBuildInputs = with pkgs; [
        clang-tools  # clang-format, clangd, etc.
        cowsay
        lolcat
      ];

      buildInputs = with arm.buildPackages; [
        arm.stdenv.cc
        gdb
        openocd
      ];

      shellHook = ''
        function print_info() {
          arm-none-eabi-gcc --version | head -n 1
          arm-none-eabi-gdb --version | head -n 1
          clang-format --version
        }
        print_info | LANGUAGE=C LC_ALL=C cowsay | lolcat

        alias gdb="arm-none-eabi-gdb"
        echo "Type 'make' to build the project."
        echo "Type 'make flash' or 'make flash-openocd' to flash the project to the device."
        echo "'gdb' is aliased to arm-none-eabi-gdb for convenience."
      '';
    };
  };
}
