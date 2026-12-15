# Carbonflake


A repository for my nixos configuration, this uses flakes and hjem for user file management.


## Flake File Hierarchy


I settled on something that made sense to me, a very simple flake structure


- The parent modules are actually in the root directory of the flake, with subdirectories for children modules for modularilty(lotta modules). The hosts are also in the root directory of the flake 

- Apps, Gaming, Development, System hold respective modules for respective things(drivers, game launchers, etc.).

- Configs for specific things like Window Managers/Compositors and other applications are in their respective <program-name>.nix or <program-name>/.


## Special Thanks


- [Vimjoyer](https://www.youtube.com/@vimjoyer) for teaching the basic of nix and nixos

- [hauntedcupoftea](https://github.com/hauntedcupoftea) for introducing me to the world of linux and showing me the cool shit. And helping me(alot)

- [Pewdiepie's Linux video](https://www.youtube.com/watch?v=pVI_smLgTY0) for being the final push I needed to switch from Windows(aside from Windows 10 EoL).
