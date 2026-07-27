variable "central_role_arn" {
  description = "Role Terraform assumes in the hub account."
  type        = string
}

variable "eu_role_arn" {
  description = "Role Terraform assumes in the EU spoke account (peering accepter)."
  type        = string
}

variable "eu_account_id" {
  type = string
}
