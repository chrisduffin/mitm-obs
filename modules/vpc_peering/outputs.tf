output "peering_connection_id" {
  value = aws_vpc_peering_connection.this.id
}

output "accepter_status" {
  description = "Handy for a quick sanity check after apply."
  value       = aws_vpc_peering_connection_accepter.this.accept_status
}
