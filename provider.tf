variable "kubeconfig" {
  type        = string
  default     = "~/.kube/config"
  description = "Ruta al kubeconfig a usar"
}

provider "kubernetes" {
  config_path = pathexpand(var.kubeconfig)
}

provider "helm" {
  kubernetes {
    config_path = pathexpand(var.kubeconfig)
  }
}