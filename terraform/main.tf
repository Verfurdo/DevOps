terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////.//pipe//docker_engine"
}

# Docker image letöltése
resource "docker_image" "hello_devops" {
  name         = "verfurdo/hello-devops:latest"
  keep_locally = true
}

# Docker konténer létrehozása
resource "docker_container" "hello_devops" {
  name  = "hello-devops-terraform"
  image = docker_image.hello_devops.image_id

  ports {
    internal = 5173
    external = 5174
  }
}