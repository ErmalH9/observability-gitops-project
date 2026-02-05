resource "kubernetes_deployment_v1" "podinfo" {
  metadata {
    name      = "podinfo"
    namespace = kubernetes_namespace_v1.podinfo.metadata[0].name
    labels = {
      app = "podinfo"
    }
  }

  spec {
    replicas = var.podinfo_replicas

    selector {
      match_labels = {
        app = "podinfo"
      }
    }

    template {
      metadata {
        labels = {
          app = "podinfo"
        }
      }

      spec {
        container {
          name  = "podinfo"
          image = var.podinfo_image

          port {
            container_port = 9898
          }

          resources {
            requests = {
              cpu    = "100m"
              memory = "64Mi"
            }
            limits = {
              cpu    = "500m"
              memory = "512Mi"
            }
          }
        }
      }
    }
  }

  depends_on = [kubernetes_namespace_v1.podinfo]
}

resource "kubernetes_service_v1" "podinfo" {
  metadata {
    name      = "podinfo"
    namespace = kubernetes_namespace_v1.podinfo.metadata[0].name
  }

  spec {
    selector = {
      app = "podinfo"
    }

    port {
      port        = 80
      target_port = 9898
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }

  depends_on = [kubernetes_namespace_v1.podinfo]
}
