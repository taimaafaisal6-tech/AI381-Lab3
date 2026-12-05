
output "app_url" {
  description = "Local application URL"
  value       = "http://localhost:8001"
}

output "container_name" {
  description = "Docker container name"
  value       = docker_container.api.name
}

output "network_name" {
  description = "Docker network name"
  value       = docker_network.lab.name
}
