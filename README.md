# Test that nix flake's --override-input aslo updates follow's

```
> nix eval .#lib.versions --json
{
  "a": "25.11.20250903.c6a788f",
  "b": "25.11.20250903.c6a788f",
  "n": "26.05.20251205.f61125a"
}
```

```
> nix eval .#lib.versions --json --override-input a 'github:adrian-gierakowski/nix-flake-input-a?rev=9ea3df6258171998e87b3f194a6731a7ddd85132'
warning: not writing modified lock file of flake 'git+file:///code/adrian-gierakowski/nix-flake-override-input-test':
• Updated input 'a':
    'github:adrian-gierakowski/nix-flake-input-a/72c98f02c17f6903dee6a0ac5b9b83c17241d4b3?narHash=sha256-5dltS9qnoov15I6N5145r4pkb0poW0mQXJyqA/C3ZVs%3D' (2025-12-07)
  → 'github:adrian-gierakowski/nix-flake-input-a/9ea3df6258171998e87b3f194a6731a7ddd85132?narHash=sha256-Rf1dJFTmghOtUx/BUZ4ujfW9esCFdfJp12kb2N/HcPg%3D' (2025-12-07)
• Updated input 'a/nixpkgs':
    'github:NixOS/nixpkgs/c6a788f552b7b7af703b1a29802a7233c0067908?narHash=sha256-6n/n1GZQ/vi%2BLhFXMSyoseKdNfc2QQaSBXJdgamrbkE%3D' (2025-09-03)
  → 'github:nixos/nixpkgs/f61125a668a320878494449750330ca58b78c557?narHash=sha256-BmPWzogsG2GsXZtlT%2BMTcAWeDK5hkbGRZTeZNW42fwA%3D' (2025-12-05)
{
  "a": "26.05.20251205.f61125a",
  "b": "26.05.20251205.f61125a",
  "n": "26.05.20251205.f61125a"
}
```

since `b.inputs.nixpkgs.follows = "a/nixpkgs";`, overriding `a` also affect `b`
