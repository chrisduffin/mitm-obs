output "service_name" {
  description = "Feed this to each hub's privatelink_endpoint module via remote state."
  value       = aws_vpc_endpoint_service.this.service_name
}
