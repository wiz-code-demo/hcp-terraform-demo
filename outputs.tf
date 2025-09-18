output "region" {
  description = "The AWS region used"
  value       = var.aws_region
}

output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "DNS name of the ALB"
  value       = aws_lb.main.dns_name
}

output "instance_public_ips" {
  description = "Public IPs of EC2 instances"
  value       = [for i in aws_instance.web : i.public_ip]
}
