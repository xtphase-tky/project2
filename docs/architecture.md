---

# 📄 `docs/architecture.md`

```md id="sec_arch_doc"
# Architecture Overview

## System Design

This infrastructure is designed with a strong emphasis on security and isolation.

### Flow

Internet → ALB → EC2 → RDS

---

## Components

### 1. VPC
- Private network boundary
- CIDR: 10.0.0.0/16

---

### 2. Subnets
- Public Subnets:
  - Load Balancer only
- Private Subnets:
  - EC2 instances
  - RDS database

---

### 3. Application Load Balancer
- Only public-facing component
- Routes traffic to EC2 instances
- Performs health checks

---

### 4. EC2 Instances
- Located in private subnets
- No public IP addresses
- Serve application requests

---

### 5. RDS
- Fully private database
- Multi-AZ deployment
- No public exposure

---

### 6. Secrets Manager
- Stores database credentials securely

---

### 7. Monitoring
- CloudWatch: metrics and logs
- CloudTrail: API audit logs

---

## Design Goals

- Minimize attack surface
- Enforce strict access control
- Ensure high availability
