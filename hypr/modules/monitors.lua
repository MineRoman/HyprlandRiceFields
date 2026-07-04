------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
hl.monitor({
    output   = "DP-3",
    mode     = "2560x1440@180",
    position = "auto",
    scale    = "auto",
    bitdepth = 8,
})

hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@144",
    position = "-1440x-560",
    scale    = "auto",
    bitdepth = 8,
    transform = 1,
})

hl.workspace_rule({
    workspace = "10",
    monitor = "DP-1",
    persistent = true,
    default = true,
})

hl.workspace_rule({ workspace = "0", monitor = "DP-3"})
hl.workspace_rule({ workspace = "1", monitor = "DP-3", default = true })
hl.workspace_rule({ workspace = "2", monitor = "DP-3"})
hl.workspace_rule({ workspace = "3", monitor = "DP-3"})
hl.workspace_rule({ workspace = "4", monitor = "DP-3"})
hl.workspace_rule({ workspace = "5", monitor = "DP-3"})
hl.workspace_rule({ workspace = "6", monitor = "DP-3"})
hl.workspace_rule({ workspace = "7", monitor = "DP-3"})
hl.workspace_rule({ workspace = "8", monitor = "DP-3"})
