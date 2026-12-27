Assignment 02: Deploy a Multi-Tier Web Stack with Terraform and Nginx 

1. Project Overview 

This project deploys a multi-tier web application on AWS using Terraform. It creates a custom VPC, a public subnet, an Internet Gateway, security groups, and four EC2 instances. 

One Nginx server acts as an HTTPS reverse proxy and load balancer. Two Apache servers handle normal traffic, while a third Apache server acts as a backup. 

2. Architecture Diagram 

Internet
   |
   v
Nginx Reverse Proxy (HTTPS)
   |
   +------ Apache web-1 (Primary)
   |
   +------ Apache web-2 (Primary)
   |
   +------ Apache web-3 (Backup)

AWS Region: ap-southeast-1 (Singapore) 

Availability Zone: ap-southeast-1a 

Operating System: Amazon Linux 2023 

Instance Type: t3.micro 

3. Prerequisites 

AWS account with permission to create and delete resources. 

AWS CLI configured with appropriate credentials. 

Terraform installed. 

SSH key pair. 

Git and GitHub repository. 

Internet connectivity. 

4. Project Structure 

project/ 
├── main.tf 
├── variables.tf 
├── terraform.tfvars.example 
├── outputs.tf 
├── locals.tf 
├── .gitignore 
├── modules/ 
│   ├── networking/ 
│   ├── security/ 
│   └── webserver/ 
└── scripts/ 
    ├── apache.sh 
    ├── nginx.sh 
    └── nginx.conf 

5. Network Architecture 

The VPC is declared in the root main.tf using aws_vpc.myapp_vpc. 

The VPC ID and its default route table ID are passed to the networking module. The module creates a public subnet and an Internet Gateway. 

The default route table routes 0.0.0.0/0 through the Internet Gateway. This allows instances with public IP addresses to communicate with the internet. 

The subnet uses CIDR 10.0.10.0/24, while the VPC uses 10.0.0.0/16. 

6. Terraform Modules 

Networking Module 

Creates: 

Public subnet 

Internet Gateway 

Default route table association 

Default internet route 

Security Module 

Creates two security groups. 

Nginx Security Group 

SSH port 22: restricted to the administrator's public IP. 

HTTP port 80: public access. 

HTTPS port 443: public access. 

Apache Security Group 

SSH port 22: restricted to the administrator's public IP. 

HTTP port 80: allowed only from the Nginx security group. 

Webserver Module 

A reusable module creates the EC2 instances using shared configuration. 

Inputs: 

Instance name and suffix 

AMI ID 

Instance type 

Availability Zone 

Subnet ID 

Security group ID 

Public SSH key 

User data script 

Backend private IP addresses 

Common tags 

Outputs: 

Instance ID 

Public IP address 

Private IP address 

7. Backend Configuration 

Three Apache backend servers are configured: 

Server 

Role 

Private IP 

web-1 

Primary 

10.0.10.15 

web-2 

Primary 

10.0.10.172 

web-3 

Backup 

10.0.10.119 

Nginx distributes requests between web-1 and web-2. The third server is configured as a backup and receives traffic when both primary servers are unavailable. 

8. Nginx Configuration 

Nginx provides: 

HTTPS using a self-signed SSL certificate. 

HTTP to HTTPS redirection. 

Reverse proxy and load balancing. 

Backup backend failover. 

Response caching. 

Security response headers. 

Custom 404, 429, 502 and 503 error pages. 

Request rate limiting. 

Backend health monitoring. 

9. Deployment Instructions 

Initialize Terraform: 

terraform init 

Validate configuration: 

terraform validate 

Format configuration: 

terraform fmt -recursive 

Review deployment plan: 

terraform plan 

Deploy infrastructure: 

terraform apply 

View outputs: 

terraform output 

10. Testing and Verification 

The following tests were performed: 

Verified Nginx HTTPS access. 

Verified HTTP to HTTPS redirection. 

Confirmed load balancing between web-1 and web-2. 

Verified cache MISS and HIT responses. 

Stopped primary backends and confirmed backup activation. 

Restored primary backends and verified normal traffic. 

Verified SSL certificate and security headers. 

Tested custom 404, 502 and 503 error pages. 

Tested HTTP 429 rate limiting. 

Verified backend health checks and log entries. 

11. Health Monitoring and Logs 

The health-check script is located at: 

/usr/local/bin/backend-health-check.sh 

The systemd timer is configured to run the health check every 30 seconds. 

Health-check log: 

/var/log/nginx/backend-health-check.log 

Nginx logs: 

/var/log/nginx/access.log 

/var/log/nginx/error.log 

12. Troubleshooting 

Nginx returns 502: Check Apache service status, backend private IPs, and security-group rules. 

HTTPS certificate warning: The lab uses a self-signed certificate, so browsers may display a security warning. 

Cache does not show HIT: Repeat the same URL and query string, then inspect the cache response header. 

Backend unavailable: Run the health-check script and inspect the backend service. 

Terraform destroy fails: Check that no other Terraform operation is running and review the state. 

13. Backup and High Availability Limitations 

The backup test demonstrates that Nginx can route traffic to web-3 when both primary Apache backends are unavailable. 

However, this design has one Nginx proxy in one Availability Zone. Therefore, the proxy and Availability Zone remain single points of failure. Production high availability would require multiple proxy instances and deployment across multiple Availability Zones. 

14. Cleanup 

After testing, remove the AWS infrastructure using: 

terraform destroy 

Confirm that the resources belong to this assignment before approving destruction. 

Verify the Terraform state: 

terraform state list 

Verify that no active assignment EC2 instances remain in Singapore. 

15. Conclusion 

This project demonstrates infrastructure automation using Terraform, modular AWS resource management, secure networking, Nginx reverse proxy configuration, HTTPS, load balancing, caching, failover, custom error pages, rate limiting, and backend health monitoring. 

 
