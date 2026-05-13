# Standard AWS Provider configuration
provider "aws" {
  region = var.region
}

# Create a Security Group for Consul (UI, RPC, Serf, DNS)
resource "aws_security_group" "consul_sg" {
  name        = "consul-traffic"
  description = "Allow Consul and Nginx traffic"

  ingress {
    from_port   = 8500 # Consul UI
    to_port     = 8500
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80 # Nginx Web
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Provision the EC2 instance for the Consul Server
resource "aws_instance" "consul_node" {
  ami                    = "ami-0c55b159cbfafe1f0" # Ubuntu 22.04
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.consul_sg.id]

  tags = {
    Name = "Consul-Server-Node"
    Role = "Service-Registry"
  }
}
