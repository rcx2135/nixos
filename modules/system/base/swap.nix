{
  den.aspects.system.swap = {
    nixos = {
      boot.kernel.sysctl = {
        "fs.file-max" = 524288;
      };

      zramSwap = {
        enable = true;
        memoryMax = 32 * 1024 * 1024 * 1024;
      };
    };
  };
}
