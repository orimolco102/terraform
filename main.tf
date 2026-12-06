resource "random_pet" "project_name" {
  length = 2
}

resource "random_password" "app_password" {
  length  = 12
  special = false
}

resource "local_file" "hello" {
  content  = "Hello! from ${var.project-owner}"
  filename = "${path.module}/output/${var.environment}/hello.txt"
}

resource "local_file" "settings" {
  content = jsonencode({
    project_name  = random_pet.project_name.id
    environment   = var.environment
    project_owner = var.project-owner
    app_port      = var.app-port
  })
  filename = "${path.module}/output/${var.environment}/settings.json"
}

resource "local_sensitive_file" "secret" {
  content         = random_password.app_password.result
  filename        = "${path.module}/output/${var.environment}/secrets/secret.txt"
  file_permission = "0600"
}

provider "kubernetes" {
  config_path    = "/home/ori/k3s.yaml"
  config_context = "kind-tf-labs"
}

resource "kubernetes_namespace_v1" "app" {
  metadata {
    name = "${var.environment}-${random_pet.project_name.id}"
  }
}

resource "kubernetes_config_map_v1" "config_map" {
  metadata {
    name      = "app-config"
    namespace = kubernetes_namespace_v1.app.metadata[0].name
  }

  data = {
    project_name  = random_pet.project_name.id
    environment   = var.environment
    project_owner = var.project-owner
    app_port      = tostring(var.app-port)
  }
}