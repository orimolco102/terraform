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