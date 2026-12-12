variable "influxdb_url" {
  description = "External LoadBalancer URL for InfluxDB on fabio"
  type        = string
  default     = "http://192.168.1.18:8086"
}

variable "influxdb_admin_token" {
  description = "Admin API token used to provision InfluxDB resources"
  type        = string
  sensitive   = true
}

variable "kubeconfig_path" {
  description = "Path to K3s kubeconfig file"
  type        = string
  default     = "~/.kube/config" 
}
