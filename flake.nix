{
  description = "Example nix-darwin system flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-homebrew.url = "github:zhaofengli/nix-homebrew";

    mac-app-util.url = "github:hraban/mac-app-util";

    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";

    android-nixpkgs = {
      url = "github:tadfisher/android-nixpkgs";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    downmix-renderer = {
      url = "github:peqdb/macos";
      flake = false;
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    nix-darwin,
    home-manager,
    nix-homebrew,
    mac-app-util,
    nix-vscode-extensions,
    android-nixpkgs,
    downmix-renderer,
    ...
  }: {
    darwinConfigurations = {
      "macos" = nix-darwin.lib.darwinSystem {
        specialArgs = {inherit self;};
        modules = [
          {networking.hostName = "macos";}
          ./system
          nix-homebrew.darwinModules.default
          mac-app-util.darwinModules.default
          home-manager.darwinModules.home-manager
          {
            home-manager.sharedModules = [
              mac-app-util.homeManagerModules.default
              android-nixpkgs.hmModule
            ];
          }
          {
            nixpkgs.overlays = [
              nix-vscode-extensions.overlays.default
              android-nixpkgs.overlays.default
            ];
          }
          ./home
        ];
      };
    };
  };
}
