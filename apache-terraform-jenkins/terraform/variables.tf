
variable "kubeconfig_path" {
  description = "Path to Kubernetes kubeconfig file"
  type        = string
}

variable "namespace_name" {
  description = "Kubernetes namespace"
  type        = string
  default     = "apache-demo"
}

variable "pod_name" {
  description = "Apache Kubernetes Pod name"
  type        = string
  default     = "apache-terraform-pod"
}

variable "app_label" {
  description = "Apache application label"
  type        = string
  default     = "apache"
}

variable "container_image" {
  description = "Apache Docker Hub image"
  type        = string
  default     = "bhkumar/apache2-custom:v1"
}
