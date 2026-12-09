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
