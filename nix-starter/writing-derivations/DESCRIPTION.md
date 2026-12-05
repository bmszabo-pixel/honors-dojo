You've evaluated Nix expressions and pulled tools into shells. Now you'll write
a **derivation**. This is Nix's recipe for *building* something into the store. This is
what `nix build` actually reads every time you run it.

Write a derivation in any `.nix` that builds an output
containing a file with the exact text:

    nix derivations rock

Then build it, capture the output into a proof file, and run the checker:

```
nix store cat "$(nix-build myfile.nix --no-out-link)/message.txt" > ~/proof.txt
/challenge/run
```

Hint: use `stdenv.mkDerivation` with an `installPhase` that creates `$out` and
writes the file into it. Good luck, you might need it here ;)