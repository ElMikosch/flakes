{config, pkgs, ...}:

{
	home.username = "mathias";
	home.homeDirectory = "/home/mathias";
	home.stateVersion = "25.05";

	programs.bash = {
		enable = true;
		shellAliases = {
			nrs = "sudo nixos-rebuild switch";
			hello = "echo hello hahahahahah";
		};
	};
	
	programs.git = {
		userName = "elmikosch";
		userEmail = "mathias.mikosch@googlemail.com";
	};

	home.file.".config" = {
		source = "/home/mathias/dotfiles";
		recursive = true;
	};

	home.packages = with pkgs; [
		bat
		godot
	];
}
