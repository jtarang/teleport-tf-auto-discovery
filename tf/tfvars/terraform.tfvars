# ==============================
# General Configuration
# ==============================
aws_region  = "us-west-1"      # AWS region for resources
user_prefix = "jasmit" # Prefix for user-specific resources
teleport_discovery_tag_value = "jasmit.tarang"

# Tagging for resources
tags = {
  "teleport.dev/creator" = "jasmit.tarang@goteleport.com" # Creator's email
  "Owner"                = "Jasmit Tarang"                # Resource owner
  "Team"                 = "Solutions Engineering"        # Team responsible
  "teleport-discovery"   = "jasmit.tarang"
}

# ==============================
# VPC Configuration
# ==============================
vpc_cidr_block       = "11.0.0.0/16"                  # CIDR block for VPC
public_subnet_cidrs  = ["11.0.1.0/24", "11.0.2.0/24"] # CIDR blocks for public subnets
private_subnet_cidrs = ["11.0.3.0/24", "11.0.4.0/24"] # CIDR blocks for private subnets
availability_zones   = ["us-west-1a", "us-west-1b"]   # Availability zones for resource distribution

# ==============================
# EC2 Instance/ASG Configuration
# ==============================
linux_ec2_bootstrap_script_path = "../scripts/remote/install-teleport-debian.sh"                  # Path to EC2 bootstrap script
linux_ec2_ami_ssm_parameter     = "/aws/service/debian/release/bookworm/latest/amd64"             # SSM parameter for AMI ID
linux_ec2_instance_type         = "t3.small"                                                      # EC2 instance type
linux_ec2_image_id              = ""                                                              # Leave empty for dynamic selection via AWS API

# Windows
windows_ec2_bootstrap_script_path = "../scripts/remote/windows-teleport-install.ps1"                                # Path to EC2 bootstrap script
windows_ec2_ami_ssm_parameter     = "/aws/service/ami-windows-latest/Windows_Server-2019-English-Full-Base" # SSM parameter for AMI ID
windows_ec2_instance_type         = "t3a.small"                                                             # EC2 instance type
windows_ec2_image_id              = ""                                                                      # Leave empty for dynamic selection via AWS API
teleport_display_name_strip_string = "jasmit-" # strips jasmit from any string that will a Teleport Display Name

# Generic
map_public_ip_on_launch = true         # Enable public IP mapping on EC2 launch
ssh_key_name            = "jasmit-rsa" # ${first_name} only, it gets appened with the region in the template # SSH key name for EC2 access


# ==============================
# Teleport Configuration
# ==============================
# Teleport Configuration for EC2 Instances
teleport_edition = "enterprise" # Teleport edition to be used
# teleport_address and teleport_identity is grabbed from tctl env

# ==============================
# EKS Cluster Configuration
# ==============================
eks_cluster_version       = "1.33"     # Kubernetes version for EKS cluster
eks_node_instance_type    = "t2.micro" # EC2 instance type for EKS worker nodes
eks_node_desired_capacity = 2          # Desired number of worker nodes
eks_node_min_capacity     = 1          # Minimum number of worker nodes
eks_node_max_capacity     = 2          # Maximum number of worker nodes

# ==============================
# Database Instance Configuration
# ==============================
rds_db_instance_identifier = "jasmit-discovery-rds" # Identifier for RDS instance
rds_db_username            = "localDbAdmin"          # Database username
# db_password is now managed in Secrets Manager
rds_db_name                    = "transactionsDb"     # Name of the database
rds_db_port                    = 5432                 # Port for database access
rds_db_instance_class          = "db.t4g.micro"       # RDS instance type
rds_db_allocated_storage       = 20                   # Storage allocated for the RDS instance in GB
rds_db_storage_type            = "gp2"                # Type of storage for RDS (gp2 for General Purpose SSD)
rds_db_engine                  = "postgres"           # Database engine (PostgreSQL)
rds_db_engine_version          = "17.4"               # Version of PostgreSQL
rds_db_publicly_accessible     = true                 # Make the database publicly accessible
rds_db_multi_az                = false                # Multi-AZ for high availability (false = no)
rds_db_backup_retention_period = 1                    # Retention period for database backups (in days)
rds_db_skip_final_snapshot     = true                 # Skip final snapshot when deleting RDS instance
rds_db_storage_encrypted       = false                # Whether storage should be encrypted
rds_db_parameter_group_name    = "default.postgres17" # Parameter group for PostgreSQL
rds_db_teleport_admin_user     = "teleport-db-admin"  # Teleport admin user to manage users

# ==============================
# IAM Configuration
# ==============================
iam_role_and_policy_prefix = "jasmit-discovery-test"