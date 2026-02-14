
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


# Project Demo:

The below resources were provisioned:

1. Custom VPC:
<img width="1359" height="548" alt="awsvpc" src="https://github.com/user-attachments/assets/c6ccd5fe-2150-4bc9-9bfe-e18523e5d406" />

<img width="1344" height="567" alt="awsvpcinfo" src="https://github.com/user-attachments/assets/49714579-1450-4c88-ad3d-b1be72b7f4df" />

2. Public subnet:
<img width="1361" height="567" alt="awssubnet" src="https://github.com/user-attachments/assets/aa2cd430-5f53-44bd-9adb-43e80c6f939a" />

3. Internet Gateway:
<img width="1364" height="521" alt="internetgw" src="https://github.com/user-attachments/assets/c8c27141-29df-4697-8e5e-21773a2af376" />

4. Route table:
<img width="1355" height="578" alt="routetable" src="https://github.com/user-attachments/assets/e3e48363-7243-464f-9654-15d3dc270d6e" />

5. Security Group:
<img width="1365" height="569" alt="awssg" src="https://github.com/user-attachments/assets/d58376d1-da8f-44cd-bcee-16af4c089546" />

6. EC2 Instance:
<img width="1350" height="562" alt="ec2" src="https://github.com/user-attachments/assets/5b35595f-8f07-4d2f-b384-812638299026" />

7. Nginx web server deployed:
<img width="939" height="363" alt="terrsitedeploy" src="https://github.com/user-attachments/assets/776ab8db-093b-4755-a7dd-931d97d148a3" />


----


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

