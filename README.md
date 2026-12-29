<div align="center">
    <img src="Logo/sharknix.png"
        title="Fish Flake" alt="Sharknix logo" width="120" />
    <h1>Fish Flake</h1>
    <p>
        My Personal NixOS dotfiles 
        Feel free to inspire from it
</div>

## Preview

![Preview](screenshot.png)

## Rebuild from stock NixOS

```bash
nix-shell -p git --run 'git clone https://github.com/Matko802/fish-flake /home/matko/fish-flake'

echo 'experimental-features = nix-command flakes' | sudo tee -a /etc/nix/nix.conf

sudo nixos-rebuild switch --flake /home/matko/fish-flake#machine2
```

Replace `machine2` with `machine1` for machine1.
