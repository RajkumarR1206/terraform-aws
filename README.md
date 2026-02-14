
---

# Terraform AWS Web Server Infrastructure

This project demonstrates how to provision a simple web server infrastructure on AWS using Terraform.

It is designed to showcase:

* Infrastructure as Code (IaC)
* Modular Terraform file structure
* AWS networking fundamentals
* EC2 provisioning with automated web server setup

---

## Architecture Overview

This project creates:

* Custom VPC
* Public Subnet
* Internet Gateway
* Route Table + Association
* Security Group (HTTP + SSH access)
* EC2 Instance
* Nginx Web Server installed via User Data

All resources are provisioned using Terraform.

---

## Project Structure

```
terraform-aws-webserver/
├── provider.tf
├── variables.tf
├── vpc.tf
├── ec2.tf
├── outputs.tf
```

---

## File Explanation

### provider.tf

* Configures AWS provider
* Defines region

### variables.tf

* Declares reusable variables
* Makes infrastructure configurable

### vpc.tf

* Creates VPC
* Public Subnet
* Internet Gateway
* Route Table
* Route Table Association

### ec2.tf

* Security Group
* EC2 Instance
* Nginx installation using User Data script

### outputs.tf

* Displays public IP after deployment

---

## Technologies Used

* Terraform
* AWS EC2
* AWS VPC
* Amazon Linux 2
* Nginx

---

## How to Deploy

### 1. Clone the repository

```bash
git clone https://github.com/RajkumarR1206/terraform-aws.git
cd terraform-aws
```

*(Ensure the folder name matches your actual repository name.)*

---

### 2. Initialize Terraform

```bash
terraform init
```

---

### 3. Validate configuration

```bash
terraform validate
```

---

### 4. Plan the infrastructure

```bash
terraform plan
```

---

### 5. Apply the configuration

```bash
terraform apply
```

Type:

```
yes
```

After successful deployment, Terraform will output the public IP of the EC2 instance.

Open in browser:

```
http://<EC2-Public-IP>
```

You should see the default Nginx welcome page.

---

## Security Notes

* SSH (port 22) is open — recommended to restrict to your IP in production.
* HTTP (port 80) is open to the internet.
* This project is for learning and demonstration purposes.

---

## What This Project Demonstrates

* Understanding of AWS networking
* Infrastructure provisioning using Terraform
* EC2 bootstrapping with User Data
* Clean Terraform file organization
* Reproducible cloud environments

---

## Cleanup

To destroy all created resources:

```bash
terraform destroy
```

---

## Future Improvements

* Add Application Load Balancer (ALB)
* Add Auto Scaling Group
* Create reusable Terraform modules
* Remote backend (S3 + DynamoDB)
* CI/CD pipeline integration

---

## Author

Rajkumar R

Created as part of hands-on Terraform and cloud infrastructure practice.

---

