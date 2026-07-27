variable "name" {
  type = string
}

variable "probe_targets" {
  description = "region key -> endpoint URL the canary should hit (e.g. { eu = \"https://eu.internal/health\" })."
  type        = map(string)
  default     = {}
}

variable "artifact_bucket" {
  type    = string
  default = ""
}

variable "canary_role_arn" {
  type    = string
  default = ""
}

variable "canary_zip_path" {
  type    = string
  default = ""
}

variable "tags" {
  type    = map(string)
  default = {}
}
