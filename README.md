# ❄️ projeto-nix

Configuração **NixOS** com Flakes para a máquina `nixos`, organizada em módulos.

## 📁 Estrutura

```
flake.nix                      # entrada do flake (nixosConfigurations.nixos)
hosts/
├── nixos.nix                  # configuração específica desta máquina
└── hardware-configuration.nix # gerado pelo nixos-generate-config
modules/
├── system-base.nix            # base do sistema (kernel mais recente, pacotes)
├── users.nix                  # usuários
├── desktop/cinnamon.nix       # ambiente Cinnamon
├── services/networking.nix    # rede
└── applications/
    ├── common.nix             # ferramentas do sistema (ex.: Git, Baobab, monitor do GNOME)
    └── desktop-apps.nix       # aplicativos gráficos (ex.: VS Code)
```

## ▶️ Como aplicar

```bash
# validar e construir sem ativar
nix flake check
sudo nixos-rebuild build --flake .#nixos

# aplicar e tornar o boot padrão
sudo nixos-rebuild switch --flake .#nixos
```

Para usar em outra máquina, troque o `hostName` em `hosts/nixos.nix`, gere um novo `hardware-configuration.nix` e ajuste o nome em `nixosConfigurations`.

## 🧰 Ambientes por linguagem

Dentro da pasta de um projeto:

```bash
nix flake init -t github:AdamGabriel1/projeto-nix#go
git add flake.nix .envrc    # o Nix só enxerga arquivos no Git
nix develop
```

| Modelo | O que traz |
|---|---|
| `go` | Go: go, gopls, golangci-lint, delve |
| `rust` | Rust: cargo, rustc, clippy, rustfmt, rust-analyzer |
| `python` | Python com uv: python3, uv, ruff |
| `node` | Node.js com pnpm: nodejs, pnpm |
| `dotnet` | .NET: dotnet-sdk |
| `riscv` | C para RISC-V, com GDB e QEMU: llvmPackages.clang-unwrapped, lld, gdb, qemu |

Com o [direnv](https://direnv.net), `direnv allow` abre o ambiente ao entrar na pasta. Guarde o `flake.lock` no Git: é ele que fixa as versões. No NixOS, use estes modelos; nos outros sistemas, o polyenv cobre as versões das linguagens.

## 🔬 apps-lab

[`apps-lab/`](apps-lab) compara o NixOS com outras distribuições, com 12 critérios e medições de CPU, RAM e temperatura.

```bash
cd apps-lab
scripts/monitor.sh -d 600 -i 5 -o resultados/nixos-$(date +%Y%m%d)
make check
```

## Licença

MIT. Veja [LICENSE](LICENSE).
