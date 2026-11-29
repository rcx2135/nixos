{
  den.aspects.software.ai.homeManager = {
    programs.pi-coding-agent = {
      enable = true;
      mutableSettings = false;

      settings = {
        defaultTools = [ "+codemode" ];

        codemode = {
          mode = "on";
        };
        defaultThinkingLevel = "high";
        packages = [
          "npm:@gotgenes/pi-anthropic-auth"
          "npm:pi-nano-gpt-provider"
          "npm:pi-subagents"
          "npm:pi-web-access"
          "npm:pi-slate"
          "git:github.com/blader/humanizer"
          "npm:pi-mcp-adapter"
          "npm:pi-google-services"
          "npm:pi-myusage"
          "npm:pi-goal"
          "npm:pi-btw"
          "npm:pi-interactive-shell"
        ];
      };

    };
  };
}
