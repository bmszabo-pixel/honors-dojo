Time to use Nix's time machine.

Every time you change your installed packages, Nix saves a snapshot called a
**generation**. The old ones don't disappear which means you can **roll back** to a
previous state instantly. No uninstall or cleanup needed.

1. Install `cowsay` into your profile.
2. Install `hello` into your profile. This creates a new **generation**.
3. **Roll back** one generation so your profile has `cowsay` again but not `hello`.

Then capture your profile state and run the checker:

```
nix profile list > ~/list.txt
nix profile history > ~/history.txt
/challenge/run
```

Useful commands: `nix profile list`, `nix profile history`, `nix profile rollback`.