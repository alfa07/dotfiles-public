# env.nu
#
# Installed by:
# version = "0.106.1"
#
# Previously, environment variables were typically configured in `env.nu`.
# In general, most configuration can and should be performed in `config.nu`
# or one of the autoload directories.
#
# This file is generated for backwards compatibility for now.
# It is loaded before config.nu and login.nu
#
# See https://www.nushell.sh/book/configuration.html
#
# Also see `help config env` for more options.
#
# You can remove these comments if you want or leave
# them for future reference.
# Host-specific settings: optional, untracked site.nu next to this file (see
# AGENTS.md). `source` needs a parse-time path that exists, hence /dev/null.
const site_nu = ($nu.default-config-dir | path join 'site.nu')
source (if ($site_nu | path exists) { $site_nu } else { '/dev/null' })
