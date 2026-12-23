# ResilientWeb-AWS
Highly available AWS web application with ALB, Auto Scaling, RDS, automated deployment and CloudWatch monitoring.
# ResilientWeb | AWS Cloud Infrastructure

## Project Overview

ResilientWeb is a scalable, fault-tolerant web application deployed on AWS. The project demonstrates cloud networking, load balancing, automated instance recovery, database integration, secure credential management and infrastructure monitoring.

## Architecture

![AWS Architecture](Architecture/aws-architecture.png)

## AWS Services Used

| Service | Purpose |
|---|---|
| Amazon VPC | Custom network infrastructure |
| Amazon EC2 | Apache and PHP web servers |
| Application Load Balancer | Traffic distribution |
| EC2 Auto Scaling | Automatic scaling and instance recovery |
| Amazon RDS | MySQL database |
| AWS IAM | Role-based access control |
| AWS Systems Manager | Secure credential management |
| Amazon CloudWatch | Infrastructure monitoring |
| Amazon SNS | Email notifications |

## Key Features

- Two Availability Zones for web-tier high availability.
- Public and private subnet architecture.
- Automatic EC2 instance replacement.
- Automated application deployment using Launch Templates and User Data.
- PHP application integrated with RDS MySQL.
- Secure database credential retrieval using Parameter Store and IAM.
- Application-level health checks.
- CPU-based scaling policy and monitoring alerts.

## Testing and Validation

- Verified traffic distribution across both EC2 instances.
- Tested automatic instance replacement.
- Verified database read and write operations.
- Validated automated application deployment through Instance Refresh.
- Verified SNS email notification delivery.

## Project Limitations

- RDS uses Single-AZ deployment to minimize costs.
- CPU-based scaling and alarm triggering were configured but not load-tested.
- HTTP is used for this learning environment.

## Project Status

Implementation and functional testing completed.
