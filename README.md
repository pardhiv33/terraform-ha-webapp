<<<<<<< HEAD
# terraform-ha-webapp
Designed and implemented a modular Terraform-based 3-tier AWS infrastructure with high availability, scalability, and secure network isolation using VPC, ALB, Auto Scaling, and RDS.
=======
terraform-ha-webapp/
│
├── modules/                     # Reusable infrastructure components
│   │
│   ├── vpc/                     # Network layer (foundation)
│   │   ├── main.tf              # Creates VPC, subnets, IGW, routing
│   │   ├── variables.tf         # Inputs (CIDR, AZs, subnet ranges)
│   │   └── outputs.tf           # Outputs (vpc_id, subnet_ids)
│   │
│   ├── launch-template/         # EC2 configuration (blueprint)
│   │   ├── main.tf              # Defines AMI, instance type, user_data
│   │   ├── variables.tf         # Inputs (AMI, type, SGs)
│   │   └── outputs.tf           # Output (launch_template_id)
│   │
│   ├── autoscaling/             # Scaling layer
│   │   ├── main.tf              # Creates Auto Scaling Group
│   │   ├── variables.tf         # Inputs (min, max, desired, subnets)
│   │   └── outputs.tf           # Output (asg_name)
│   │
│   ├── alb/                     # Web layer (entry point)
│   │   ├── main.tf              # ALB, target group, listener
│   │   ├── variables.tf         # Inputs (VPC, subnets, ASG)
│   │   └── outputs.tf           # Output (alb_dns)
│   │
│   └── rds/                     # Database layer
│       ├── main.tf              # RDS instance + subnet group
│       ├── variables.tf         # Inputs (DB name, user, password)
│       └── outputs.tf           # Output (db_endpoint)
│
├── env/                         # Environment-specific configs
│   │
│   └── dev/                     # Development environment
│       ├── main.tf              # Calls all modules (wiring)
│       ├── variables.tf         # Declares variables
│       ├── terraform.tfvars     # Actual values (DO NOT push secrets)
│       └── provider.tf          # AWS provider config
│
├── .gitignore                   # Ignore sensitive & temp files
├── README.md                    # Project explanation (very important)

>>>>>>> 3c4af5f (Initial commit - Terraform 3-tier architecture)
