{
  description = "Aaqel's G14 NixOS Config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland.url = "git+https://github.com/hyprwm/Hyprland?submodules=1";

    nixos-hardware.url = "github:Masacaai/nixos-hardware/master";
  };

  outputs = { self, nixpkgs, home-manager, hyprland, nixos-hardware, ... }: {
    nixosConfigurations.g14 = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit hyprland nixos-hardware; };
     
      modules = [
        ./configuration.nix

        hyprland.nixosModules.default

        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            users.masacaai = import ./home.nix;
            extraSpecialArgs = { inherit hyprland; };
            backupFileExtension = ".bak";
          };
        }
      ];
    };
  };
}
