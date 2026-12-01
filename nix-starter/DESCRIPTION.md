An introduction to **Nix** which is a purely functional package manager, and the ecosystem around it including flakes, Home Manager and NixOS.
- You'll query the Nix store, pull in tools on demand, roll back broken environments, write and fix Nix code, and evaluate real-world style configs.
- Nix powers reproducible dev environments, CI pipelines and entire operating systems, so these skills transfer far beyond this module.

Each reading covers everything you need for the challenges that follow it, so read it first.

Notes:
- The challenge environment has **no internet**. Every package you need is already in the Nix store pre installed.
- Nix here runs through [nix-portable](https://github.com/DavHau/nix-portable), so the first `nix` command in a fresh challenge can take a little while. After that, it's quick.

This module was created by [Botond Szabo](https://github.com/botond-szabo).