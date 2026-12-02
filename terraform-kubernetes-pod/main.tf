
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.38"
    }
  }
}

provider "kubernetes" {
  config_path = var.kubeconfig_path
}

resource "kubernetes_namespace_v1" "demo" {
  metadata {
    name = var.namespace_name
  }
}

resource "kubernetes_pod_v1" "nginx" {
  metadata {
    name      = var.pod_name
    namespace = kubernetes_namespace_v1.demo.metadata[0].name

    labels = {
      app = var.app_label
    }
  }

  spec {
    container {
      name  = "nginx"
      image = var.container_image

      port {
        container_port = 80
      }
    }

    restart_policy = "Always"
  }
}
