# ❄️ NixOS Configuration

Personal declarative [NixOS](https://nixos.org) and [Home Manager](https://wiki.nixos.org/wiki/Home_Manager) configurations managed with [Nix Flakes](https://wiki.nixos.org/wiki/Flakes).

## 📂 Repository Structure

```text
.
├── common/         # Shared system configurations, modules, and Home Manager setup
├── hosts/          # Machine-specific configurations and hardware profiles
├── flake.nix       # Flake inputs, outputs, and system definitions
├── flake.lock      # Locked dependency versions for reproducible builds
└── LICENSE         # GNU General Public License v3.0
└── README.md       # This readme
```

## 🚀 Getting Started & Usage

### Setup

Clone this repository into `~/nixos-dotfiles` (required for the built-in shell aliases to resolve properly):

```bash
git clone git@github.com:luboganev/nixos.git ~/nixos-dotfiles
cd ~/nixos-dotfiles
```

### Apply Configuration

**First-time setup:** On a fresh install, the `nrs` alias is not yet active and the system hostname defaults to `nixos`. Run the full rebuild command once with your explicit target hostname to apply the configuration and set the hostname:

```bash
sudo nixos-rebuild switch --flake ~/nixos-dotfiles#<hostname>
```
Make sure to pick a correct existing host name. You can read more about the available host names below.

**Subsequent rebuilds:** Once the hostname and Home Manager environment are active, you can rebuild and switch anytime using the built-in `nrs` shell alias:

```bash
nrs
```

This is aliased in `common/home.nix` to:
```bash
sudo nixos-rebuild switch --flake ~/nixos-dotfiles#
```
*(Leaving the flake target blank after `#` tells NixOS to automatically select the configuration matching the current system's hostname.)*

### Update Dependencies

To update all flake inputs (`nixpkgs`, Home Manager, etc.) and write the changes to `flake.lock`:

```bash
nix flake update --flake ~/nixos-dotfiles
```

### Update NixOS

1. Update NixOS version in the `inputs` of `flake.nix`
    1. `nixpkgs.url`
    1. `home-manager.url`
1. Update `home.stateVersion` in `common/home.nix`

## 🖥️ Available hosts

| Hostname | Description / Role |
| :--- | :--- |
| `<gaming-pc>` | My main PC |
| `<mini-pc>` | My secondary mini pc |

Make sure to use the correct host name when first setting up. In case you need to extend the predefined ones or rename them, make sure to make the necessary changes also in the flake.nix file and the subfolders in hosts.

## 📄 License

This project is licensed under the **GNU General Public License v3.0** — see the [LICENSE](LICENSE) file for details.
