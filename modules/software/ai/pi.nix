{ pkgs, ... }: {
  den.aspects.software.ai = {
    programs.pi-coding-agent = {
      enable = true;


      mutableSettings = true;

      settings = {
        defaultThinkingLevel = "high";

        packages = [

          "npm:@gotgenes/pi-anthropic-auth"
        ];
      };

    };
  };
}
