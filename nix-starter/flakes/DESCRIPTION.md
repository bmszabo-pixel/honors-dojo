Flakes are how real Nix projects are structured. Let's write one!

Make a directory with a `flake.nix` whose **default package** builds an output
containing a file `message.txt` with the exact text.

    flakes are reproducible

Build it with `nix build .#`, then point the checker at that directory:

```
/challenge/run <dir-with-flake.nix>
```

Hint: Remember earlier how filenames didn't matter, **THEY 100% MATTER NOW!**