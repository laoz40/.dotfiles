{ pkgs, ... }:

{
  programs.dank-material-shell = {
    enable = true;
    systemd.enable = false;
    enableVPN = false;
    enableDynamicTheming = false;
    enableAudioWavelength = false;
  };

  targets.genericLinux.gpu.nvidia = {
    enable = true;
    version = "620.85.02";
    sha256 = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
  };

  nixpkgs.config = {
    allowUnfreePredicate = pkg: pkgs.lib.getName pkg == "nvidia-x11";
    nvidia.acceptLicense = true;
  };
}
