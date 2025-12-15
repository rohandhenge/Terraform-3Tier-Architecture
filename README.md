# 🚀 Terraform 3-Tier AWS Architecture (VPC + EC2 + S3)

This project provisions a **3-Tier AWS Architecture** using **Terraform**. It follows Infrastructure as Code (IaC) best practices and is suitable for **learning, demos, and entry-level DevOps projects**.

---

## 📌 Architecture Overview

![](./img/overview.jpg)

**Components created:**

* Custom VPC
* Internet Gateway
* Public & Private Subnets (Multi-AZ)
* Route Table & Association
* Security Group
* EC2 Instances (Web, App, DB)
* S3 Bucket (Terraform state / project bucket)

```
Internet
   |
[ Internet Gateway ]
   |
[ Public Subnet ]  ---> Web Server (EC2)
                     App Server (EC2)
                     DB Server  (EC2)

[ Private Subnet 1 ]
[ Private Subnet 2 ]

S3 Bucket (Terraform State / Project Storage)
```

---

## 🛠 Prerequisites

Before running this project, ensure you have:

* AWS Account
* IAM User with AdministratorAccess (for learning)
* AWS CLI installed & configured
* Terraform >= v1.3 installed
* Existing EC2 Key Pair (used for SSH)

Check versions:

```bash
aws --version
terraform --version
```

---

## 📂 Project Structure

```
.
├── main.tf          # Core infrastructure code
├── variables.tf     # Input variables
├── README.md        # Documentation
```

---

## ⚙️ Resources Explained

### 1️⃣ Provider

* AWS provider configured for **ap-south-1 (Mumbai)** region
![](./img/init.png)
![](./img/apply.png)

### 2️⃣ VPC

* CIDR: `10.0.0.0/16`
* Acts as the network foundation
![](./img/vpc.png)

### 3️⃣ Internet Gateway

* Allows internet access to public subnet
![](./img/internet%20gateway.png)

### 4️⃣ Subnets

* **Public Subnet** (Web/App/DB instances attached)
* **Private Subnet 1 & 2** (future-ready for RDS/App)
![](./img/subnets.png)

### 5️⃣ Route Table

* Public route table with `0.0.0.0/0 → IGW`
![](./img/route%20tables.png)

### 6️⃣ Security Group

**Inbound rules:**

* SSH (22)
* HTTP (80)
* HTTPS (443)
* MySQL (3306)

**Outbound:**

* Allow all traffic
![](./img/security%20groups.png)

### 7️⃣ EC2 Instances

* Web Server
* App Server
* Database Server

All instances use:

* AMI: Amazon Linux
* Type: `t3.micro`
![](./img/instances.png)

### 8️⃣ S3 Bucket

* Bucket name: `my-3tier-bucket-tf`
* Used for Terraform state or storage
* `prevent_destroy = true` enabled for safety
![](./img/s3%20bucket.png)
---

## 🔐 Important Best Practice

```hcl
lifecycle {
  prevent_destroy = true
}
```

✔ Prevents accidental deletion of critical S3 buckets

---

## ▶️ How to Run (Bash Commands)

### Step 1: Clone Project

```bash
git clone <repo-url>
cd terraform-3tier
```

### Step 2: Initialize Terraform

```bash
terraform init
```

### Step 3: Preview Changes

```bash
terraform plan
```

### Step 4: Apply Infrastructure

```bash
terraform apply
```

Type `yes` when prompted.

---

## 🧹 Cleanup (Destroy)

⚠️ **S3 bucket will NOT be deleted** due to `prevent_destroy`

```bash
terraform destroy
```

To delete bucket manually:

* Remove `prevent_destroy`
* Empty all objects & versions

---

## 🧠 Common Errors & Fixes

### ❌ BucketNotEmpty Error

Reason:

* Versioning enabled
* Objects exist

Fix:

* Delete all object versions
* Or enable `prevent_destroy`

---

## 🎯 Learning Outcomes

* Real-world Terraform workflow
* AWS VPC networking basics
* EC2 provisioning
* Security Group management
* S3 lifecycle protection
* DevOps best practices

---

## 📌 Author

**Rohan Dhenge**
 AWS & DevOps Engineer 

---

## ⭐ Recommendation

If this project helped you:

* ⭐ Star the repo
* 🧑‍💻 Modify to add ALB, Auto Scaling, RDS
* 📘 Use for interviews & portfolio


