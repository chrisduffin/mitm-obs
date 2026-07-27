variable "name" {
  description = "Endpoint name, e.g. hub-ew1-to-eu."
  type        = string
}

variable "service_name" {
  description = "Endpoint service name from the spoke's privatelink_service module."
  type        = string
}

variable "consumer_vpc_id" {
  type = string
}

variable "consumer_subnet_ids" {
  type = list(string)
}

variable "consumer_cidr" {
  description = "Hub CIDR, used to scope the endpoint security group ingress."
  type        = string
}

variable "tags" {
  type    = map(string)
  default = {}
}
