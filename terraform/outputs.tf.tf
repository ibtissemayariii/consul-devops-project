output "server_public_ip" {
  description = "The public IP of the Consul server"
  value       = aws_instance.consul_node.public_ip
}
