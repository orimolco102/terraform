output "project_name" {
    value = random_pet.project_name.id
}

output "app_password" {
    value     = random_password.app_password.result
    sensitive = true
}

output "settings_file" {
    value = local_file.settings.filename
}