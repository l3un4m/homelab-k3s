# 1. Read existing InfluxDB organization and bucket (read-only)
data "influxdb_organization" "homelab" {
  name = "homelab"
}

data "influxdb_bucket" "apple_health" {
  name = "apple_health"
}

# 2. Mint a least-privilege READ-ONLY token specifically for Grafana
resource "influxdb_authorization" "grafana_ro" {
  org_id      = data.influxdb_organization.homelab.id
  description = "Read-only apple_health token for Grafana (managed by Terraform)"

  permissions = [
    {
      action = "read"
      resource = {
        type   = "buckets"
        id     = data.influxdb_bucket.apple_health.id
        org_id = data.influxdb_organization.homelab.id
      }
    }
  ]
}

# 3. Chain the generated InfluxDB token into a Kubernetes Secret
resource "kubernetes_secret_v1" "influxdb_datasource" {
  metadata {
    name      = "influxdb-datasource"
    namespace = "monitoring"
    labels = {
      grafana_datasource = "1"
    }
  }

  data = {
    "influxdb-datasource.yaml" = yamlencode({
      apiVersion = 1
      datasources = [
        {
          name          = "InfluxDB"
          type          = "influxdb"
          uid           = "influxdb-apple-health"
          access        = "proxy"
          url           = "http://influxdb.health.svc.cluster.local:8086"
          jsonData = {
            version       = "Flux"
            organization  = "homelab"
            defaultBucket = "apple_health"
          }
          secureJsonData = {
            token = influxdb_authorization.grafana_ro.token
          }
        }
      ]
    })
  }
}
