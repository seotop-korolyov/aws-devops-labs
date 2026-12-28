variable "allowed_ports" {
  description = "Allowed incoming TCP ports"
  type        = set(number)
  default     = [80, 443]
}

variable "allowed_cidr_bloks" {
  description = "Allowed source networks"
  type        = list(string)
  default     = ["10.0.0.0/8"]
}