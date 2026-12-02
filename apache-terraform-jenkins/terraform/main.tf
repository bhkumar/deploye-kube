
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

resource "kubernetes_pod_v1" "apache" {
  metadata {
    name      = var.pod_name
    namespace = var.namespace_name

    labels = {
      app = var.app_label
    }
  }

  spec {
    container {
      name              = "apache"
      image             = var.container_image
      image_pull_policy = "Always"

      port {
        container_port = 80
      }
    }

    restart_policy = "Always"
  }
}
