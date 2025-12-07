{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    a.url = "github:adrian-gierakowski/nix-flake-input-a";
    b.url = "github:adrian-gierakowski/nix-flake-input-b";
    b.inputs.nixpkgs.follows = "a/nixpkgs";
  };

  outputs =
    {
      a,
      b,
      nixpkgs,
      ...
    }:
    {

      lib.versions = {
        a = a.lib.version;
        b = b.lib.version;
        n = nixpkgs.lib.version;
      };
    };
}
