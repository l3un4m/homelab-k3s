terraform {
  required_version = ">= 1.6.0"

  required_providers {
    porkbun = {
      source  = "cullenmcdermott/porkbun"
    }
  }
}

provider "porkbun" {
  api_key        = var.porkbun_api_key
  secret_key = var.porkbun_secret_key
}
