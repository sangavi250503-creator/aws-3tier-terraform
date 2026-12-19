# aws-3tier-terraform
# High Availability 3-Tier AWS Architecture with Terraform

## Overview

This project demonstrates a highly available AWS 3-tier architecture designed using Terraform.

## Architecture Components

- VPC
- Public Subnets
- Private Subnets
- Internet Gateway
- Application Load Balancer
- EC2 Instances
- Amazon RDS

## Architecture Diagram

See the architecture folder for the complete design diagram.

## Technologies Used

- AWS
- Terraform
- GitHub Actions
- Draw.io

## Project Goal

To demonstrate Infrastructure as Code (IaC), high availability, and cloud architecture design using Terraform.
# High-Availability 3-Tier AWS Architecture with Terraform

## Project Overview

This project demonstrates the design of a highly available
3-tier AWS architecture using Terraform Infrastructure as Code.

The infrastructure is defined through Terraform configuration
files and automatically validated using GitHub Actions.

## Architecture Diagram

![AWS Architecture](architecture/architecture-diagram.png)

## AWS Services

- Amazon VPC
- Public and Private Subnets
- Internet Gateway
- Application Load Balancer
- Amazon EC2
- Amazon RDS MySQL
- Security Groups

## High Availability

- EC2 instances defined across two Availability Zones
- Application Load Balancer for traffic distribution
- Multi-AZ RDS configuration

## Automation

GitHub Actions automatically performs:

1. Terraform formatting
2. Terraform initialization
3. Terraform configuration validation

## Technologies Used

- AWS
- Terraform
- GitHub Actions
- GitHub
- Draw.io

## Project Status

Terraform configuration validated successfully.

Note: AWS infrastructure has not been deployed because
this project was developed without an AWS account.
