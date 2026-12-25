{
  description = "Ambiente de desenvolvimento: C para RISC-V, com GDB e QEMU";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        packages = with pkgs; [ llvmPackages.clang-unwrapped lld gdb qemu ];
      };
    });
  };
}
