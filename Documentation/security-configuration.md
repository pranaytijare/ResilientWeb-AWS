# Security Configuration

## 1. Security Groups

| Security Group | Protocol | Port | Source |
|---|---|---|---|
| ALB-SG | HTTP | 80 | 0.0.0.0/0 |
| EC2-SG | HTTP | 80 | ALB-SG |
| EC2-SG | SSH | 22 | Administrator IP |
| RDS-SG | MySQL | 3306 | EC2-SG |

## 2. Network Security

- Application Load Balancer deployed across public subnets.
- EC2 web servers accept HTTP traffic only from the ALB security group.
- RDS database isolated in private subnets.
- Public database access disabled.
- Private route table has no internet gateway route.

## 3. IAM Configuration

- IAM Role: `Project-EC2-Role`
- IAM Policy: `Project-SSM-Policy`
- Restricted `ssm:GetParameter` permission to the required database password parameter.
- No hardcoded AWS access keys.

## 4. Credential Management

- Database password stored in AWS Systems Manager Parameter Store.
- Parameter: `/project/db/password`
- Type: SecureString
- Password retrieved automatically during EC2 initialization.
- Database configuration file protected with `root:apache` ownership and `640` permissions.

## 5. Security Limitations

- HTTPS is not configured in this learning environment.
- EC2 instances use public subnets with restricted inbound access.
- Production deployments should use private application subnets, HTTPS and a dedicated least-privilege database user.
