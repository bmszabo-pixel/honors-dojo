You've built derivations and packaged them with flakes. **Home Manager** is what
puts all of that to work on *you*. It lets you declare your entire user
environment such as dotfiles, installed packages, and program settings as a
single Nix configuration. It then applies it reproducibly across multiple machines. 
Instead of hand-editing `~/.bashrc` or installing tools one by one, you describe the end state in Nix and
Home Manager makes your home match it. This allows you to sync the same settings on two separate macs for example.

A Home Manager config is just an attribute set of options. One of the simplest is
`home.file`, which declaratively creates files in your home directory.

Write a `home.nix` that declares the file `managed.txt` with the exact contents:

    managed by home-manager

Write it as a **plain attribute set** which remember, is not a function. As an example:

```nix
{
  home.file."managed.txt".text = "managed by home-manager";
}
```

Then run the checker on it:

```
/challenge/run home.nix
```

Note: On a real machine you would apply this with `home-manager switch`. Here we
*evaluate* your configuration to confirm it declares the file correctly. This is
the heart of what Home Manager reads when it builds your environment. Since this Docker container
doest have access to the internet, you will not see the full output of what Home Manger would tell you in a real environment. 