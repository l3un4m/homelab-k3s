terraform {
  required_version = ">= 1.6.0"

  required_providers {
    vault = {
      source  = "hashicorp/vault"
      version = "~> 5.9"
    }
    porkbun = {
      source  = "cullenmcdermott/porkbun"
    }
  }
}
provider "vault" {
  address = "http://127.0.0.1:8200"
}

ephemeral "vault_kv_secret_v2" "porkbun" {
  mount = "secret"
  name  = "terraform/porkbun"
}

provider "porkbun" {
  api_key    = ephemeral.vault_kv_secret_v2.porkbun.data["api_key"]
  secret_key = ephemeral.vault_kv_secret_v2.porkbun.data["secret_key"]
}
