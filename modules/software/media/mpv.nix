{ den, ... }:
{
  den.aspects.software.media = {
    includes = [

      (den.batteries.unfree [
        "cuda13.4-cuda_cudart-13.4.92"
        "cuda_cudart"
        "cuda_nvcc"
        "libnvvm"
        "cccl"
        "cuda_crt"
        "libnpp"
        "libcublas"
        "cuda_nvrtc"
        "libcufft"
        "libnvjitlink"
      ])
    ];

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [

          (mpv.override {
            scripts = with mpvScripts; [
              webtorrent-mpv-hook
            ];
          })

        ];
      };
  };
}
