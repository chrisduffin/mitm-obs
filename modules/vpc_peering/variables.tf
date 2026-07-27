variable "name" {
  description = "Peering name, e.g. central-to-eu."
  type        = string
}

# --- requester side (the hub) ---

variable "requester_vpc_id" {
  type = string
}

variable "requester_vpc_cidr" {
  type = string
}

variable "requester_route_table_ids" {
  description = "Route tables on the requester that need a route to the accepter CIDR."
  type        = list(string)
}

# --- accepter side (the spoke) ---

variable "accepter_vpc_id" {
  type = string
}

variable "accepter_vpc_cidr" {
  type = string
}

variable "accepter_account_id" {
  type = string
}

variable "accepter_region" {
  description = "Region of the accepter VPC. Set per spoke (us-east-1, ca-central-1, ...)."
  type        = string
}

variable "accepter_route_table_ids" {
  description = "Return-path route tables on the spoke. Often just the ones fronting the API."
  type        = list(string)
  default     = []
}

variable "tags" {
  type    = map(string)
  default = {}
}
