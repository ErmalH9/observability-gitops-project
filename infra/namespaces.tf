resource "kubernetes_namespace_v1" "monitoring" {
  metadata {
    name = var.monitoring_namespace
  }
}

resource "kubernetes_namespace_v1" "podinfo" {
  metadata {
    name = var.podinfo_namespace
  }
}
