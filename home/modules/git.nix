{ config, pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
       user = {
         email = "billymeier92@proton.me";
         name = "billymeier92";
       };

       "includeIf.gitdir:/home/god/Projects/turaga/cluido/".path =
        "${config.home.homeDirectory}/.config/git/turaga";

    };
  };

  home.file.".config/git/turaga".text = ''
    [user]
      name = "idk-whois"
      email = "332452045+idk-whois@users.noreply.github.com"
  '';
}
