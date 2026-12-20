{ pkgs, ... }:
{
  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm;
    rocmOverrideGfx = "10.3.0";
    environmentVariables = {
      OLLAMA_KEEP_ALIVE = "15m";
      OLLAMA_NUM_PARALLEL = "1";
    };
  };
}
