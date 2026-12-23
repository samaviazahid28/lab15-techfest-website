# Tech Fest Website – Automated Deployment on AWS

## Project Overview
This project demonstrates automated website deployment on AWS using Terraform and Ansible.

Terraform provisions the cloud infrastructure, while Ansible configures the EC2 instances, installs Nginx, and deploys the Tech Fest website. An AWS Application Load Balancer distributes incoming HTTP requests between two web servers.

## Technologies Used
- AWS EC2
- AWS VPC, Subnets, Internet Gateway and Route Tables
- AWS Application Load Balancer
- Amazon S3 for Terraform remote state
- Terraform
- Ansible
- Ubuntu 22.04
- Nginx
- Git and GitHub

## Architecture
1. A VPC with CIDR block `10.0.0.0/16`.
2. Two public subnets in different Availability Zones.
3. An Internet Gateway and public route table.
4. Two Ubuntu EC2 web servers.
5. Security groups allowing HTTP traffic and restricted SSH access.
6. An Application Load Balancer forwarding HTTP traffic to both servers.
7. An S3 bucket storing Terraform remote state.

## Project Structure
```text
lab15-techfest-website/
├── ansible/
│   ├── deploy.yml
│   └── inventory.ini
├── terraform/
│   ├── backend.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── variables.tf
│   └── terraform.tfvars.example
├── website/
│   └── index.html.j2
├── .gitignore
└── README.md
```

## Deployment Steps

### 1. Initialize Terraform
```bash
cd terraform
terraform init
terraform fmt
terraform validate
```

### 2. Create AWS Infrastructure
```bash
terraform plan
terraform apply
```

### 3. Configure Ansible Inventory
Add the public IP addresses from Terraform outputs to `ansible/inventory.ini`.

### 4. Test Server Connectivity
```bash
ansible webservers -i ansible/inventory.ini -m ping
```

### 5. Deploy the Website
```bash
ansible-playbook -i ansible/inventory.ini ansible/deploy.yml
```

### 6. Access the Website
Use the `load_balancer_url` output from Terraform to access the Tech Fest website.

The webpage displays the hostname of the EC2 instance responding to the request.

### 7. Verify Idempotency
Run the Ansible playbook again. The second run should report `changed=0` when the servers are already configured.

### 8. Verify Infrastructure
```bash
terraform plan
```
Expected result: No changes.

### 9. Clean Up AWS Resources
```bash
terraform destroy
```

## Security and Cost Considerations
- SSH access is restricted to the administrator's public IP address.
- HTTP traffic is allowed through port 80.
- Terraform state is stored in an encrypted, versioned S3 bucket.
- Private keys and Terraform state files are excluded from Git.
- EC2 instances and the Application Load Balancer can incur AWS charges. Destroy resources after testing.

## Additional Feature
Terraform formatting and configuration validation are performed using `terraform fmt` and `terraform validate`.

## Project Outcome
Successfully provisioned AWS infrastructure using Terraform, configured two Ubuntu web servers using Ansible, deployed a dynamic Tech Fest webpage, and verified load balancing through an Application Load Balancer.