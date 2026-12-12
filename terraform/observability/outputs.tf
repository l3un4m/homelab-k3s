output "grafana_authorization_id" {
  description = "ID of the read-only InfluxDB token created for Grafana"
  value       = influxdb_authorization.grafana_ro.id
}
