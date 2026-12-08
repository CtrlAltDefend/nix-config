{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
  ];

  services.yggdrasil = {
    enable = true;

    settings = {
      Peers = [
  "tls://ygg.mkg20001.io:443"
        "tls://ygg7.mk16.de:1338?key=000000086278b5f3ba1eb63acb5b7f6e406f04ce83990dee9c07f49011e375ae"

      ];
    };
  };
}
