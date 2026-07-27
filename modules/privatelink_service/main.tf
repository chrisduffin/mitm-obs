# PrivateLink provider side
resource "aws_vpc_endpoint_service" "this" {
  acceptance_required        = true
  network_load_balancer_arns = [var.nlb_arn]

  allowed_principals = var.allowed_principals

  tags = merge(var.tags, { Name = "${var.name}-svc" })
}
