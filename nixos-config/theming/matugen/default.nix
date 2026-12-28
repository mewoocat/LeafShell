{ config, ... } : {
  hjem.users.${config.leaf-shell.user} = {
    clobberFiles = true;
    files = {
      ".config/matugen" = {
        source = ./config;
      };
    };
  };
}
