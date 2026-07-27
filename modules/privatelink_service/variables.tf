variable "name" {
  description = "Service name, e.g. eu-api."
  type        = string
}

variable "nlb_arn" {
  description = "ARN of the NLB fronting the regional API."
  type        = string
}

variable "allowed_principals" {
  description = "Principals allowed to connect. The central account, which covers both hub regions."
  type        = list(string)
}

variable "tags" {
  type    = map(string)
  default = {}
}
