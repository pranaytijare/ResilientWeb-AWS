# Testing and Validation

## 1. Functional Testing

| Test | Result | Status |
|---|---|---|
| ALB accessibility | Application accessible through ALB | Passed |
| Load balancing | Requests served by both EC2 instances | Passed |
| Target group health | Both instances healthy | Passed |
| Database connectivity | MySQL data retrieved successfully | Passed |
| Instance replacement | ASG automatically replaced terminated instance | Passed |
| Instance Refresh | Automated application deployment successful | Passed |
| SNS notification | Test email received successfully | Passed |

## 2. Fault Tolerance

Manually terminated an EC2 instance and verified that the Auto Scaling Group automatically launched a replacement to maintain the desired capacity.

## 3. Automated Deployment

Validated automated application deployment and secure database credential retrieval through Instance Refresh.

## 4. Test Evidence

Implementation and validation screenshots are available in the [Screenshots](../Screenshots/) directory.

## 5. Conclusion

Successfully validated web-tier high availability, load balancing, automated instance recovery, database connectivity and secure credential management.
