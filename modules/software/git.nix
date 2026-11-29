{
  den.aspects.software.git.homeManager = {
    programs.git = {
      enable = true;
      settings = {
        user = {
          name = "rcx2135";
          email = "rcx2135@rcx2135.fyi";
        };
        alias = {
          st = "status";
          lg = "log --oneline --graph --decorate";
        };
        core.editor = "nano";
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
      };
    };

  };
}
