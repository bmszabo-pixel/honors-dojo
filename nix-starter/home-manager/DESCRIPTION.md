Home-manager lets you declare your entire user environment such as dotfiles, packages,
and program settings directly in Nix.

Write a `home.nix` that declaratively creates the file `~/managed.txt` with the
exact contents:

    managed by home-manager

Apply your configuration, then run `/challenge/run`.

Hint: `home.file."managed.txt".text = "managed by home-manager";`

Then run:

```
/challenge/run home.nix
```

Note: On a real machine you'd apply this with `home-manager switch`. Here we evaluate
your configuration to check it's declared correctly.