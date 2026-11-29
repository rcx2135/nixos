{ den, ... }:
{
  den.aspects.software.cad = {
    includes = [
      (den.batteries.unfree [
        "blender"
        "cccl"
        "cuda_compat"
        "cuda_crt"
        "cuda_cudart"
        "cuda_nvcc"
        "libnvvm"
      ])
    ];

    homeManager =
      args@{ pkgs, ... }:
      {
        home.packages = [
          (pkgs.blender.override {
            cudaSupport = args.osConfig.hardware.nvidia.enabled or false;
          })
        ];
      };
  };
}
