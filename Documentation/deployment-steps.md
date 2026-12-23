# AWS Infrastructure Deployment

## 1. Network Configuration

- Region: `us-east-1`
- VPC: `Project-VPC`
- CIDR: `10.0.0.0/16`

| Subnet | CIDR | Availability Zone |
|---|---|---|
| Public-Subnet-1 | 10.0.1.0/24 | us-east-1a |
| Public-Subnet-2 | 10.0.2.0/24 | us-east-1b |
| Private-Subnet-1 | 10.0.3.0/24 | us-east-1a |
| Private-Subnet-2 | 10.0.4.0/24 | us-east-1b |

- Attached Internet Gateway (`Project-IGW`).
- Configured public and private route tables.
- Private subnets have no direct internet access.

## 2. Database Deployment

- Created RDS MySQL instance (`project-db`).
- Configured Single-AZ deployment.
- Created a database subnet group using both private subnets.
- Disabled public database access.
- Initialized the database using `database.sql`.

## 3. IAM and Credential Management

- Created `Project-EC2-Role`.
- Configured `Project-SSM-Policy`.
- Stored the database password as a SecureString parameter at `/project/db/password`.

## 4. Launch Template

- Name: `Project-LT`
- AMI: Amazon Linux 2023
- Instance type: `t3.micro`
- Storage: 8 GiB
- Configured IAM role, security group and User Data.
- Automated Apache, PHP and application deployment.

## 5. Application Load Balancer

- Name: `Project-ALB`
- Type: Internet-facing
- Listener: HTTP port 80
- Target group: `Project-TG`
- Health check path: `/index.php`
- Enabled both public Availability Zones.

## 6. Auto Scaling Group

- Name: `Project-ASG`
- Minimum capacity: 2
- Desired capacity: 2
- Maximum capacity: 4
- Target CPU utilization: 50%
- Health check grace period: 300 seconds
- Enabled Elastic Load Balancing health checks.

## 7. Monitoring and Notifications

- Created CloudWatch alarm `Project-High-CPU-Alarm`.
- CPU threshold: Above 70%.
- Evaluation: Two consecutive five-minute periods.
- Configured SNS topic `Project-CPU-Alert`.
- Confirmed email subscription.

## 8. Final Validation

- Verified application accessibility through ALB.
- Verified database connectivity.
- Tested automatic EC2 replacement.
- Validated automated deployment through Instance Refresh.
- Verified SNS notification delivery.
