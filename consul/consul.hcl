# Server mode settings
server           = true
bootstrap_expect = 1
datacenter       = "dc1"
data_dir         = "/var/consul"

# Network settings
bind_addr   = "0.0.0.0" # Listen on all interfaces
client_addr = "0.0.0.0" # Allow UI access from anywhere

# CRITICAL: Security setting to allow our health check scripts
enable_script_checks = true

ui_config {
  enabled = true
}
