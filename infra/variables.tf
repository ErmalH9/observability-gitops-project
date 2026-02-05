variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "monitoring_namespace" {
  description = "Kubernetes namespace for monitoring stack"
  type        = string
  default     = "monitoring"
}

variable "podinfo_namespace" {
  description = "Kubernetes namespace for podinfo application"
  type        = string
  default     = "podinfo"
}

variable "podinfo_image" {
  description = "Docker image for podinfo"
  type        = string
  default     = "ghcr.io/stefanprodan/podinfo:3.1.0"
}

variable "podinfo_replicas" {
  description = "Number of podinfo replicas"
  type        = number
  default     = 1
}

variable "helm_chart_version" {
  description = "Version of kube-prometheus-stack Helm chart"
  type        = string
  default     = "46.4.0"
}
