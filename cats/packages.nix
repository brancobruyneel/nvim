{ nixpkgs }: {
  nvim = { ... }: {
    settings = {
      # Bundled config by default so `nix run` works anywhere;
      # set NVIM_UNWRAP to read ~/.config/nvim instead.
      wrapRc = "NVIM_UNWRAP";
    };
    categories = {
      debug = true;
      general = true;
      lang = true;
      theme = true;
      tools = true;
      testing = true;
      ai = true;
    };
    extra = {
      nixdExtras = { inherit nixpkgs; };
    };
  };
}
