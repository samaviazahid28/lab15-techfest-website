# Display EC2 public IP addresses
output "web_server_public_ips" {
  description = "Public IP addresses of web servers"
  value       = aws_instance.web[*].public_ip
}

# Display Load Balancer DNS name
output "load_balancer_url" {
  description = "Website URL through Application Load Balancer"
  value       = "http://${aws_lb.techfest.dns_name}"
}

# Display VPC ID
output "vpc_id" {
  description = "ID of the project VPC"
  value       = aws_vpc.main.id
}