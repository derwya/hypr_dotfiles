-- Desktop (derwyanator2): Ryzen 5 3600 + RTX 4070 SUPER, HP X27i main + Samsung left.
return {
    laptop = false,

    -- First entry is the main monitor (top bar, workspace 1 at login).
    -- Matched by model ("desc:" = start of the monitor description, see
    -- `hyprctl monitors`), not by port: the HP moved from DP-2 to DP-1 once and
    -- fell back to 60 Hz / scale 1. Scale 5/3 divides both resolutions exactly;
    -- the HP starts where the Samsung ends (1152).
    monitors = {
        { output = "desc:HP Inc. HP X27i",                  mode = "2560x1440@143.86", position = "1152x0", scale = "1.666667", workspaces = { 1, 2, 3, 4, 5 } },
        { output = "desc:Samsung Electric Company S22B300", mode = "1920x1080@60",     position = "0x340",  scale = "1.666667", workspaces = { 6, 7, 8, 9, 10 } },
    },

    -- NVIDIA
    env = {
        NVD_BACKEND               = "direct",
        __GLX_VENDOR_LIBRARY_NAME = "nvidia",
        GBM_BACKEND               = "nvidia-drm",
        LIBVA_DRIVER_NAME         = "nvidia",
        __VK_LAYER_NV_optimus     = "NVIDIA_only",
    },
}
