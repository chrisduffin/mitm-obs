# PrivateLink consumer side
resource "aws_security_group" "endpoint" {
  name        = "${var.name}-endpoint"
  description = "Hub interface endpoint for ${var.name}"
  vpc_id      = var.consumer_vpc_id

  ingress {
    description = "https from hub"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.consumer_cidr]
  }

  tags = merge(var.tags, { Name = "${var.name}-endpoint" })
}

resource "aws_vpc_endpoint" "this" {
  vpc_id              = var.consumer_vpc_id
  service_name        = var.service_name
  vpc_endpoint_type   = "Interface"
  subnet_ids          = var.consumer_subnet_ids
  security_group_ids  = [aws_security_group.endpoint.id]
  private_dns_enabled = false

  tags = merge(var.tags, { Name = "${var.name}-endpoint" })
}
