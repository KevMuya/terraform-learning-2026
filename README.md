# Terraform Practice Project

## Overview
This is a learning project for Terraform using the Docker provider. The goal is to use Terraform to:
- provision a Docker image from Docker Hub (`nginx:latest`)
- create a Docker container running Nginx
- mount local HTML content into the container
- expose the container on a host port
- output the URL for accessing the deployed site

## What you are learning
This project is teaching you core Terraform concepts:

- **Providers**: You are using the `kreuzwerker/docker` provider to manage Docker resources with Terraform.
- **Resources**: You define resources such as `docker_image` and `docker_container` to describe infrastructure.
- **Variables**: You use `variables.tf` to define configurable values like the container name and external port.
- **Outputs**: You expose useful results such as the local URL where the Nginx site can be reached.
- **Infrastructure as Code**: Your project demonstrates how to manage runtime infrastructure declaratively instead of manually using `docker` commands.
- **Local file mounting**: You mount the local `html/` directory into the container so Terraform deploys your custom site content.

## File breakdown

- `main.tf`
  - configures the Terraform Docker provider
  - pulls the `nginx:latest` image from Docker Hub
  - creates a Docker container that maps port `80` inside the container to a host port
  - mounts the local HTML folder into the container at `/usr/share/nginx/html`

- `variables.tf`
  - defines `container_name` with a default value of `my_custom_nginx_server`
  - defines `external_port` with a default of `8081`

- `outputs.tf`
  - defines the `server_url` output so Terraform prints the local address after apply

## Notes and suggestions

- In `main.tf`, the container name was previously set as the literal string `"var.container_name"`.
  - That has been fixed so Terraform now uses the `container_name` variable correctly.
- This project is best when the `html/` directory contains content such as `index.html` so the deployed Nginx site serves your page.

## How to use

1. Open a terminal in the project directory.
2. Run `terraform init` to initialize the provider.
3. Run `terraform plan` to preview changes.
4. Run `terraform apply` to create the Docker container.
5. Open the output URL printed by Terraform, which should be `http://localhost:8081` by default.

## Architecture diagram

```
+------------------------+         +---------------------------+
| Local machine / Project|         | Docker runtime on host    |
|                        |         |                           |
|  terraform-pratice/    |         |  Docker engine            |
|  ├─ main.tf            |         |  ├─ docker_image          |
|  ├─ variables.tf       |   --->  |  ├─ docker_container      |
|  ├─ outputs.tf         | Terraform|  |  image: nginx:latest    |
|  ├─ html/             |         |  |  port 80 -> host 8081   |
|  |  └─ index.html      |         |  |  volume mount:         |
|                        |         |  |    /usr/share/nginx/html|
+------------------------+         |  |    <= html/ folder      |
                                    +---------------------------+

User browser -> http://localhost:8081 -> Nginx container serving local HTML
```

## What you can learn next

- Add more Terraform variables or use a `terraform.tfvars` file for environment-specific settings.
- Learn about `terraform destroy` to remove the container and image cleanly.
- Try provisioning additional Docker resources such as a second container or network.
- Explore using Terraform with other providers such as AWS, Azure, or Google Cloud.
