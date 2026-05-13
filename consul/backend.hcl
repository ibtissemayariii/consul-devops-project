service {
  name = "web-backend"
  tags = ["nginx", "v1"]
  port = 80

  # Health check using a local script (curl)
  check {
    id       = "nginx-check"
    name     = "HTTP check on port 80"
    args     = ["/usr/bin/curl", "localhost"]
    interval = "10s"
    timeout  = "1s"
  }
}
