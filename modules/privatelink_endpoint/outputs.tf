output "endpoint_dns" {
  description = "Front this with a stable Route 53 record for the platform to call."
  value       = aws_vpc_endpoint.this.dns_entry
}

output "endpoint_id" {
  value = aws_vpc_endpoint.this.id
}
