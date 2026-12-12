terraform {
  required_version = ">= 1.6.0"

  required_providers {
    influxdb = {
      source  = "komminarlabs/influxdb"
      version = "~> 1.4"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.0"
    }
  }
}

provider "influxdb" {
  url   = var.influxdb_url
  token = var.influxdb_admin_token
}

provider "kubernetes" {
  config_path = var.kubeconfig_path
}
