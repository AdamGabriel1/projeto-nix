{
  description = "Configuração do NixOS para o projeto ADAM";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
  };

  outputs = inputs@{ self, nixpkgs, ... }: {
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # Importa o arquivo de configuração principal da sua máquina
        ./hosts/nixos.nix
      ];
    };

    # Ambientes por linguagem: nix flake init -t github:AdamGabriel1/projeto-nix#go
    templates = {
      go = { path = ./templates/go; description = "Go"; };
      rust = { path = ./templates/rust; description = "Rust"; };
      python = { path = ./templates/python; description = "Python com uv"; };
      node = { path = ./templates/node; description = "Node.js com pnpm"; };
      dotnet = { path = ./templates/dotnet; description = ".NET"; };
      riscv = { path = ./templates/riscv; description = "C para RISC-V, com GDB e QEMU"; };
    };
  };
}
