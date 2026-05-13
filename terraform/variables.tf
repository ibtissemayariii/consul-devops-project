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
 variable "region" {
  description = "The AWS region to deploy in"
  default     = "eu-central-1" # Bologna context: near Frankfurt region
}

variable "instance_type" {
  description = "EC2 instance size"
  default     = "t2.micro"
}

variable "key_name" {
  description = "SSH key name for access"
  type        = string
}
