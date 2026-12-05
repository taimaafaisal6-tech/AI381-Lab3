
variable "owner" {
  description = "Project owner"
  type        = string
  default     = "taimaa"
}

variable "prefix" {
  description = "Prefix for Docker resources"
  type        = string
  default     = "ai381-taimaa"
}

variable "image" {
  description = "Lab 3 Docker image"
  type        = string
  default     = "ghcr.io/taimaafaisal6-tech/ai381-lab3"
}

variable "image_tag" {
  description = "Lab 3 image version"
  type        = string
  default     = "0d09c96"
}
