Flakes are how real Nix projects are structured. Let's write one!

Make a directory with a `flake.nix` whose **default package** builds an output
containing a file `message.txt` with the exact text:

    flakes are reproducible

Build it, capture the output into a proof file, and run the checker:

```
nix store cat "$(nix build .#default --no-link --print-out-paths)/message.txt" > ~/proof.txt
/challenge/run
```

Hint: Remember earlier how filenames didn't matter? **THEY 100% MATTER NOW!**
A flake file must be named exactly `flake.nix`.