
locals {
  tags = {
    owner  = var.owner
    course = "AI381"
    lab    = "lab4"
  }
}

# 1. Download the application image
resource "docker_image" "api" {
  name         = "${var.image}:${var.image_tag}"
  keep_locally = true
}

# 2. Create a Docker network
resource "docker_network" "lab" {
  name = "${var.prefix}-network"

  labels {
    label = "owner"
    value = var.owner
  }

  labels {
    label = "course"
    value = "AI381"
  }

  labels {
    label = "lab"
    value = "lab4"
  }
}

# 3. Run the application container
resource "docker_container" "api" {
  name  = "${var.prefix}-api"
  image = docker_image.api.image_id

  restart = "unless-stopped"

  ports {
    internal = 8000
    external = 8001
  }

  networks_advanced {
    name = docker_network.lab.name
  }

  labels {
    label = "owner"
    value = var.owner
  }

  labels {
    label = "course"
    value = "AI381"
  }

  labels {
    label = "lab"
    value = "lab4"
  }
}
