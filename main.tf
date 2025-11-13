terraform {
  required_providers {
    grafana = {
      source  = "grafana/grafana"
      version = "1.42.0"
    }
  }
}

provider "grafana" {
  url  = "http://localhost:3000"
  auth = "admin:admin"   
}

# Prometheus data source
resource "grafana_data_source" "prometheus" {
  name       = "Prometheus"
  type       = "prometheus"
  url        = "http://prometheus:9090"
  is_default = true

  json_data  {
    http_method = "GET"   
  }

}

# Deploy your exported dashboard
resource "grafana_dashboard" "petclinic" {
  config_json = file("${path.module}/my-dashboard.json")
}

