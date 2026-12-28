# Project 8 – Multi-Application HTTPS Gateway with Certificate Rotation

## 1. Project Overview

This project implements a secure HTTPS gateway using Nginx.
The gateway provides access to three different backend applications
through a single public entry point.

The three backend applications are:

1. Static Nginx Website
2. Apache HTTP Server Website
3. PHP-FPM Application

Terraform is used to provision AWS infrastructure, while Ansible
is used to configure servers and manage SSL certificate rotation.

## 2. Project Objectives

- Deploy one public Nginx HTTPS gateway.
- Deploy three backend application servers.
- Configure path-based reverse proxy routing.
- Redirect HTTP traffic to HTTPS.
- Generate and manage self-signed SSL certificates.
- Automatically check certificate expiry.
- Rotate certificates safely when required.
- Restrict direct public access to backend servers.

## 3. Project Folder Structure

- terraform/: AWS infrastructure provisioning.
- terraform/modules/network/: VPC and networking resources.
- terraform/modules/gateway/: Gateway EC2 configuration.
- terraform/modules/backends/: Backend EC2 configuration.
- ansible/: Server configuration and automation.
- ansible/roles/: Application and certificate roles.
- ansible/playbooks/: Ansible playbooks.
- scripts/: Certificate checking scripts.
- screenshots/: Practical evidence.
- docs/: Architecture and technical documentation.
- report/: Final project report.

## 4. Technologies Used

- Ubuntu Server
- AWS EC2
- Terraform
- Ansible
- Nginx
- Apache HTTP Server
- PHP-FPM
- OpenSSL
- Bash
- Git and GitHub

## 5. Application Routing

The Nginx gateway will route requests as follows:

- /static/ -> Static Nginx backend
- /apache/ -> Apache backend
- /php/ -> PHP-FPM backend

## 6. Security

- HTTPS will protect communication with the gateway.
- HTTP traffic will redirect to HTTPS.
- Backend access will be restricted through security groups.
- Private keys and sensitive files will not be committed to GitHub.
- Nginx configuration will be tested before reloading.
- Certificate rotation will preserve a backup of the previous certificate.

## 7. Deployment

Terraform will provision the AWS infrastructure.
Ansible will configure the gateway and backend applications.
Certificate validation and rotation will be automated.

## 8. Testing and Evidence

Screenshots will document infrastructure deployment,
application routing, HTTPS, certificate validation,
certificate rotation, and cleanup.

## 9. Cleanup

After testing and collecting all required evidence,
Terraform destroy will be used to remove the project infrastructure
and avoid unnecessary AWS charges.

## 10. Project Status

Implementation and testing are in progress.
