{ config, pkgs, ... }:

{
   home.stateVersion = "25.05";
   nixpkgs.config.allowUnfree = true;
   
   home.packages = with pkgs; [



     # window-manager related
     waybar
     brightnessctl
     playerctl
     networkmanagerapplet
     pavucontrol

     # utils
     process-viewer # like htop but with GUI for humans

     direnv
     jq
     vim
     wget
     htop
     ctop # like htop but for containers
     vlc
     unzip
     unrar
     
#     arandr
     wlr-randr

     nautilus

     libreoffice-fresh

     klog-time-tracker # time tracker :)

     # browsers
     firefox

     # IDEs
     vscode
     pre-commit
     hadolint

     # node
     nodejs_24
     pnpm
     yarn

     # golang
     go
     gopls
     gotools
     delve
     golangci-lint

     # python
     python313Packages.huggingface-hub

     # playwright e2e tests
     playwright-driver.browsers
     mesa


     # compilers
     gcc # required for mise
     gnumake # required for mise
     gnupg # required for mise
     python313 # required for mise
     cmake
     # task management
     taskwarrior3
     taskwarrior-tui

     waveterm
     
     # AI
     gpt-cli

     # misc
     discord

     # disk utils
     gnome-disk-utility

#     packer
#     ansible
     
     #screenshots
     grim
     swappy
     slurp
     flameshot
     shotman

     affine

     # note taking tui
#     shiki
   ];


  home.sessionVariables = {
    PLAYWRIGHT_BROWSERS_PATH = "${pkgs.playwright-driver.browsers}";
    PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
    PLAYWRIGHT_HOST_PLATFORM_OVERRIDE = "ubuntu-24.04";
  };


}
