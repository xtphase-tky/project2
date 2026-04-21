# Design Decisions

## 1. Private Subnet Architecture

### Decision:
Deploy EC2 and RDS in private subnets

### Reason:
- Prevent direct internet exposure
- Reduce attack surface

---

## 2. Use of ALB

### Decision:
Expose only the load balancer

### Reason:
- Centralized entry point
- Better traffic control

---

## 3. Secrets Manager for Credentials

### Decision:
Store database credentials in Secrets Manager

### Reason:
- Avoid hardcoding secrets
- Improve security

---

## 4. IAM Role for EC2

### Decision:
Use IAM roles instead of access keys

### Reason:
- Secure access management
- No credential leakage

---

## 5. Multi-AZ RDS

### Decision:
Enable Multi-AZ deployment

### Reason:
- High availability
- Fault tolerance

---

## 6. NACL Usage

### Decision:
Add NACL as secondary layer

### Reason:
- Additional network filtering
- Defense in depth

---

## Trade-offs

- No NAT Gateway → cost saving but limited outbound access
- No HTTPS → simplified setup for demonstration

---

## Future Improvements

- HTTPS via ACM
- WAF integration
- Bastion host or SSM
- Automated security audits
