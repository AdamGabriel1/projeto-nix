{
  description = "Ambiente de desenvolvimento: Python com uv";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    devShells = nixpkgs.lib.genAttrs [ "x86_64-linux" "aarch64-linux" ] (system: let
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      default = pkgs.mkShell {
        packages = with pkgs; [ python3 uv ruff ];
        # O uv usa o Python do Nix: os que ele baixa não rodam no NixOS.
        UV_PYTHON_DOWNLOADS = "never";
      };
    });
  };
}
