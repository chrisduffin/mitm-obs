variable "eu_role_arn" {
  description = "Role Terraform assumes in the EU account."
  type        = string
}

variable "central_account_root" {
  description = "arn:aws:iam::<central-acct>:root — allowed to consume the endpoint service."
  type        = string
}
