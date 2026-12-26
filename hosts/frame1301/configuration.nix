{
  lib,
  pkgs,
  pkgs-stable,
  inputs,
  vars,
  system,
  nixpkgs,
  host,
  config,
  ...
}: {
  boot.kernelPackages = pkgs.linuxKernel.packages.linux_testing;

  services.fprintd.enable = true;
  services.thermald = {
    enable = true;
  };

  fileSystems = {
    "/" = {options = ["compress=zstd"];};
    "/home" = {options = ["compress=zstd"];};
    "/shared" = {options = ["compress=zstd"];};
    "/nix" = {options = ["compress=zstd" "noatime"];};
    "/swap" = {options = ["noatime"];};
  };

  swapDevices = [
    {
      device = "/swap/swapfile";
      size = 36 * 1024;
    }
  ];

  boot = {
    kernelParams = [
      "resume_offset=28668091"

      "xe.enable_psr=0"

      # "xe.enable_psr=1"
      # "xe.enable_psr2_sel_fetch=0"
    ];

    resumeDevice = "/dev/disk/by-uuid/df894974-92ce-4bcf-97be-2cc41fdfceed";
  };

  systemd.tmpfiles.rules = [
    "w /sys/devices/system/cpu/intel_pstate/hwp_dynamic_boost - - - - 1"
  ];

  # tpm setup
  boot.initrd.systemd.tpm2.enable = true;

  android-studio.enable = true;

  environment.systemPackages = [
    pkgs-stable.davinci-resolve
  ];

  home-manager.users.${vars.user} = {
    # opencode.enable = lib.mkForce false;

    services.timewall = {
      enable = true;
      wallpaperPath = pkgs.requireFile {
        name = "Idyll_6k.heic";
        sha256 = "sha256-a+uHNhK0GT+AXZeGlv2zJfqBJZRCjXSLNHZSBxMZ8NY=";
        message = "add file with `nix store add --mode flat /path/to/file.heic`";
      };
      config = {
        geoclue.timeout = 10000;
        setter.command = ["${pkgs.swaybg}/bin/swaybg" "-i" "%f" "-m" "fill"];
      };
    };

    git.gpgKey = "DBFA8DCA389649DB6BEE8A009B4F31A8AFE90BEB";

    home.stateVersion = "26.11";
  };

  system = {
    stateVersion = "26.11";
  };
}
