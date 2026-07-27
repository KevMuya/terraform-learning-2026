terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx_img" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx_server" {
  image = docker_image.nginx_img.image_id
  name  = var.container_name
  ports {
    internal = 80
    external = var.external_port
  }
  volumes {
    host_path      = "substr(path.cwd, 0, 1) == "/" ? "${path.cwd}/html" : "C:/Users/KevinMuya_fkmy48j/OneDrive - eOperations/Documents/Terraform Practice/terraform-pratice/html"
    container_path = "/usr/share/nginx/html"
  }
}
