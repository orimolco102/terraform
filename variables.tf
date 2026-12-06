variable "environment" {
  description = "The work env that we are working on a the moment"
  type        = string
  default     = "dev"
}

variable "project-owner" {
  description = "The project owner"
  type        = string
  default     = "Ori"
}

variable "app-port" {
  description = "The port that the app will run on"
  type        = number
  default     = 3000
}