{ pkgs, ... }:

{
  services = {
    ollama = {
      enable = true;
      host = "0.0.0.0";
      package = pkgs.ollama-rocm;
      rocmOverrideGfx = "10.3.0";
      environmentVariables = {
        HIP_VISIBLE_DEVICES = "0";
        OLLAMA_KEEP_ALIVE = "10m";
        OLLAMA_GPU_LAYERS = "999";
        OLLAMA_NUM_PARALLEL = "1";
        OLLAMA_CONTEXT_LENGTH = "32768";
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
      };
    };
    nextjs-ollama-llm-ui = {
      enable = true;
      port = 3888;
    };
  };

  systemd.services.amdgpu-power-profile = {
    description = "Set AMDGPU power-saving profile";
    wantedBy = [ "multi-user.target" ];
    after = [ "systemd-modules-load.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
    echo 2 > /sys/class/drm/card1/device/pp_power_profile_mode
  '';
  };
}
