{ config, pkgs, ... }:

{
  programs.librewolf = {   
    enable = true;
    settings = {
      "webgl.disabled" = false;
      "privacy.resistFingerprinting" = true;
      "privacy.clearOnShutdown.history" = true;
      "privacy.clearOnShutdown.cookies" = true;      
    };


    policies = (builtins.fromJSON
      (builtins.readFile ./assets/librewolf/policies.json)
    ).policies;
  };
}
