{
  den.aspects.software.ai.homeManager = {
    programs.pi-coding-agent = {
      enable = true;
      mutableSettings = true;

      settings = {
        defaultThinkingLevel = "high";
        packages = [
          "npm:@gotgenes/pi-anthropic-auth"
          "npm:pi-subagents"
          "npm:pi-web-access"
          "npm:@heyhuynhgiabuu/pi-pretty"
          "git:github.com/blader/humanizer"
          "npm:pi-mcp-adapter"
          "npm:pi-google-services"
          "npm:pi-myusage"
        ];
      };

    };
  };
}
