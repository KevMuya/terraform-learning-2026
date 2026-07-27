output "server_url" {
  value       = "http://localhost:${docker_container.nginx_server.ports[0].external}"
  description = "The URL to access your local web server"
}
