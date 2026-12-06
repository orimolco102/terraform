terraform {

  required_version = ">=1.5.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.9"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.9"
    }

    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.25"
    }
  }
}
