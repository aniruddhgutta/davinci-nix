{
  description = "DaVinci Resolve Studio with FFmpeg encoder plugin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # only used for the stock Resolve install, keep it frozen
    nixpkgs-pinned.url = "github:NixOS/nixpkgs/bb9df0af54703bcf6566ee48df34bca033672849";
  };

  outputs =
    {
      self,
      nixpkgs,
      nixpkgs-pinned,
    }:
    let
      system = "x86_64-linux";
      pinned = import nixpkgs-pinned {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      overlays.default = final: _: {
        davinci-resolve-studio = final.callPackage ./package.nix {
          davinci-pinned = pinned.davinci-resolve-studio.davinci;
        };
      };

      packages.${system}.default =
        (import nixpkgs {
          inherit system;
          config.allowUnfree = true;
          overlays = [ self.overlays.default ];
        }).davinci-resolve-studio;
    };
}
