# AWS EC2 Web Hosting with S3, IAM, CloudWatch and SNS

## 1. Project Overview

This project hosts a static website on Amazon EC2 using Apache HTTP Server.

EC2 User Data automates the initial server setup and website deployment. The EC2 instance retrieves an image from a private S3 bucket using an attached IAM role.

Amazon CloudWatch monitors CPU utilization, while an SNS topic sends email notifications when the configured CPU alarm is triggered.

## 2. AWS Services and Technologies

| Service / Technology | Purpose |
|---|---|
| Amazon EC2 | Hosts the static website |
| Amazon S3 | Stores the website image |
| AWS IAM | Grants EC2 permission to retrieve the S3 object |
| EC2 User Data | Automates server configuration and deployment |
| Amazon CloudWatch | Monitors EC2 CPU utilization |
| Amazon SNS | Delivers alarm notifications by email |
| Amazon Linux 2023 | EC2 operating system |
| Apache HTTP Server | Serves the website |
| Bash, HTML, CSS, AWS CLI | Deployment and website technologies |

## 3. Architecture

The architecture has two main workflows:

**Website deployment**
1. Users access the website through the EC2 public IP over HTTP.
2. EC2 User Data installs Apache and AWS CLI and configures the website.
3. The EC2 instance assumes its attached IAM role.
4. The role allows the instance to retrieve the website image from the private S3 bucket.
5. Apache serves the website files to visitors.

**Monitoring and alerting**
1. CloudWatch monitors EC2 CPU utilization.
2. A CloudWatch alarm evaluates the metric against the configured threshold.
3. When the alarm enters the ALARM state, it publishes a notification to SNS.
4. SNS sends an email to the confirmed subscriber.

See `architecture-diagram.png` for the architecture diagram.

## 4. Security Configuration

### EC2 Security Group

| Protocol | Port | Source | Purpose |
|---|---:|---|---|
| SSH | 22 | My IP | Administrative access |
| HTTP | 80 | 0.0.0.0/0 | Public website access |

### IAM Role

- **Role:** `EC2-S3-Website-Access-Role`
- **Policy:** `EC2-Read-Website-Image-Policy`
- **Permission:** `s3:GetObject`
- **Resource:** `arn:aws:s3:::dtyagi-web-hosting/website-image.png`

The S3 bucket remains private. The EC2 instance uses its IAM role instead of requiring public access or hardcoded AWS credentials.

## 5. Monitoring Configuration

### CloudWatch Alarm

| Setting | Value |
|---|---|
| Alarm name | EC2-High-CPU-Utilization |
| Metric | CPUUtilization |
| Statistic | Average |
| Period | 5 minutes |
| Threshold | Greater than 70% |
| Evaluation | 2 out of 2 datapoints |
| Missing data | Treat as missing |

### SNS Notification

- **Topic:** `EC2-High-CPU-Alerts`
- **Subscription:** Confirmed email subscription
- **Trigger:** CloudWatch alarm enters ALARM state

## 6. Testing and Validation

The following functionality was successfully tested:

- Website deployment and public accessibility.
- Image retrieval from the private S3 bucket.
- EC2 access to S3 through its IAM role.
- CloudWatch CPU alarm configuration.
- CPU load test triggering the alarm.
- Successful email notification through SNS.

## 7. Cleanup

Review and remove resources when they are no longer needed to avoid unnecessary AWS charges.

Resources to review include EC2, S3, CloudWatch, SNS and IAM.

