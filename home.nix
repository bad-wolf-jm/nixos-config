{config, pkgs, ...}: 

let
   dotfiles = "${config.home.homeDirectory}/.nixos-config/config"; 
   create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;

   configs = {
       qtile = "qtile";
       # nvim = "nvim";
       rofi = "rofi";
       alacritty = "alacritty";
   };
  
in {
	home.username = "jm";
	home.homeDirectory = "/home/jm";
	home.stateVersion = "26.05";
    home.packages = with pkgs; [
        neovim
        ripgrep
        nil
        nixpkgs-fmt
        nodejs
        gcc
        rofi
	vscode
	alacritty
   ];

	programs.git = {
        enable = true;
        settings = {
            user = {
                name = "Jean-Martin Albert";
                email = "jm.albert@gmail.com";
                signingkey = "~/.ssh/id_ed25519.pub";
            };

        };
    };

	programs.bash = {
		enable = true;
		shellAliases = {
			nrs = "sudo nixos-rebuild switch --flake ~/.nixos-config#tardis";
		};
	};

    xdg.configFile = builtins.mapAttrs (name: subpath: {
        source = create_symlink "${dotfiles}/{subpath}";
        recursive = true;
    }) configs;
}

