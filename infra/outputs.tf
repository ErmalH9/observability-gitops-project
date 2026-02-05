output "podinfo_service_name" {
  description = "Name of podinfo Kubernetes service"
  value       = kubernetes_service_v1.podinfo.metadata[0].name
}

output "podinfo_namespace" {
  description = "Namespace where podinfo is deployed"
  value       = kubernetes_namespace_v1.podinfo.metadata[0].name
}

output "monitoring_namespace" {
  description = "Namespace for monitoring stack"
  value       = kubernetes_namespace_v1.monitoring.metadata[0].name
}

output "prometheus_release_name" {
  description = "Name of kube-prometheus-stack Helm release"
  value       = helm_release.kube_prometheus.name
}

output "grafana_access_info" {
  description = "Info to access Grafana"
  value = {
    namespace = kubernetes_namespace_v1.monitoring.metadata[0].name
    release   = helm_release.kube_prometheus.name
    note      = "Port-forward with: kubectl port-forward -n monitoring svc/kube-prometheus-stack-grafana 3000:80"
  }
}
