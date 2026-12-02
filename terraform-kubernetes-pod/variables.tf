
variable "kubeconfig_path" {
  description = "Path to Kubernetes kubeconfig file"
  type        = string
  default     = "/root/.kube/config"
}

variable "namespace_name" {
  description = "Kubernetes namespace"
  type        = string
  default     = "terraform-demo"
}

variable "pod_name" {
  description = "Kubernetes Pod name"
  type        = string
  default     = "nginx-terraform-pod"
}

variable "app_label" {
  description = "Application label"
  type        = string
  default     = "nginx-terraform"
}

variable "container_image" {
  description = "Container image"
  type        = string
  default     = "nginx:latest"
}
