{ den, ... }:
{
  den.aspects.software.media = {
    includes = [
      (den.batteries.unfree [
        "stremio-linux-shell"
      ])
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

    homeManager =
      { config, ... }:
      let
        home = config.home.homeDirectory;
      in
      {
        home.shellAliases."dl-music" = ''
          yt-dlp --extract-audio --embed-metadata \
            --download-archive "${home}/media/music/.download-archive" \
            --paths "${home}/media/music" \
            --output '%(uploader|Unknown)s/%(title)s [%(id)s].%(ext)s'
        '';

        xdg.configFile."ncmpcpp/config".text = ''
          visualizer_data_source = ${config.xdg.dataHome}/mpd/visualizer.fifo
          visualizer_output_name = Visualizer
          visualizer_in_stereo = yes
          visualizer_type = spectrum
        '';
        services.mpd = {
          enable = true;
          musicDirectory = "${home}/media/music";

          extraConfig = ''
            audio_output {
              type "pulse"
              name "PipeWire"
            }

            audio_output {
              type "fifo"
              name "Visualizer"
              path "${config.xdg.dataHome}/mpd/visualizer.fifo"
              format "44100:16:2"
            }
          '';
        };
      };

    nixos =
      { pkgs, ... }:
      {
        environment.systemPackages = with pkgs; [
          mpv
          stremio-linux-shell
          (ncmpcpp.override { visualizerSupport = true; })
          (mpv.override {
            scripts = with mpvScripts; [
              webtorrent-mpv-hook
            ];
          })
          handbrake
        ];
      };
  };
}
