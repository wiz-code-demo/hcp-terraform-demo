<a><picture><source media="(prefers-color-scheme: dark)" srcset="https://assets.wiz.io/wiz-code/banners/pull_request_banner_dark.svg"><source media="(prefers-color-scheme: light)" srcset="https://assets.wiz.io/wiz-code/banners/pull_request_banner_light.svg"><img align="top" valign="top" alt="Wiz Remediation Pull Request Banner" title="Wiz Remediation Pull Request Banner" src="https://assets.wiz.io/wiz-code/banners/pull_request_banner_light.svg"></picture></a>

# Wiz HCP Terraform Connector Demo

This repository demonstrates the capabilities of the Wiz HCP (HashiCorp Cloud Platform) Terraform connector. It showcases how to provision and manage AWS infrastructure using Terraform while integrating with Wiz's cloud security platform.

## Overview

This demo creates a complete web application infrastructure on AWS, including:

- **VPC**: A custom Virtual Private Cloud with public subnets
- **EC2 Instances**: Multiple web servers running Apache HTTP server
- **Application Load Balancer (ALB)**: Distributing traffic across web servers
- **Security Groups**: Configured for HTTP and SSH access
- **Auto Scaling**: Infrastructure designed to scale across multiple availability zones

All resources are prefixed with `hcp-terraform-demo` for easy identification in AWS.

## Files

- `main.tf`: Main Terraform configuration with AWS infrastructure resources
- `variables.tf`: Input variables for customizing the deployment
- `outputs.tf`: Output values including VPC ID, ALB DNS name, and instance IPs
- `provider.tf`: AWS provider configuration
- `.gitignore`: Git ignore file for Terraform artifacts
- `LICENSE`: MIT license file

## Getting Started

### Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) installed (>= 1.0.0)
- AWS CLI configured with appropriate credentials
- SSH key pair created in AWS (optional, for EC2 access)

### Deployment

1. Clone this repository:

   ```sh
   git clone https://github.com/wiz-code-demo/hcp-terraform-demo.git
   cd hcp-terraform-demo
   ```

2. Initialize the Terraform project:

   ```sh
   terraform init
   ```

3. Review and customize variables in `variables.tf` if needed

4. Plan your infrastructure deployment:

   ```sh
   terraform plan
   ```

5. Apply the configuration to create the infrastructure:

   ```sh
   terraform apply
   ```

6. Access your web application using the ALB DNS name from the output

### Cleanup

To destroy the infrastructure when done:

```sh
terraform destroy
```

## Wiz Integration

This demo repository is designed to work with Wiz's HCP Terraform connector, which provides:

- **Security Scanning**: Automated security analysis of Terraform configurations
- **Policy Enforcement**: Ensures compliance with organizational security policies
- **Risk Assessment**: Identifies potential security risks before deployment
- **Continuous Monitoring**: Ongoing security monitoring of deployed infrastructure

## Architecture

The infrastructure deployed by this demo includes:

```
Internet Gateway
       |
   Public Subnets (2 AZs)
       |
Application Load Balancer
       |
   EC2 Web Servers (Apache)
```

All components are secured with appropriate security groups and deployed across multiple availability zones for high availability.
