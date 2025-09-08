# AWS VPC Terraform Module

[![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![AWS](https://img.shields.io/badge/AWS-%23FF9900.svg?style=for-the-badge&logo=amazon-aws&logoColor=white)](https://aws.amazon.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)

A production-ready Terraform module for creating a secure, scalable AWS VPC with public and private subnets across multiple availability zones.

## 🚀 Features

- **Multi-AZ Support**: Automatically distributes subnets across availability zones
- **Public & Private Subnets**: Secure network architecture with proper routing
- **NAT Gateways**: Optional NAT gateways for private subnet internet access
- **Security Groups**: Pre-configured security groups for web and database tiers
- **Flow Logs**: Optional VPC Flow Logs for network monitoring
- **Highly Configurable**: Extensive customization options
- **Production Ready**: Follows AWS best practices and security guidelines

## 📋 Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | ~> 5.0 |

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                        VPC (10.0.0.0/16)                   │
├─────────────────────────────────────────────────────────────┤
│  Public Subnets          │  Private Subnets                │
│  ┌─────────────────┐     │  ┌─────────────────┐             │
│  │ AZ-1: 10.0.1.0/24│     │  │ AZ-1: 10.0.11.0/24│            │
│  │ AZ-2: 10.0.2.0/24│     │  │ AZ-2: 10.0.12.0/24│            │
│  └─────────────────┘     │  └─────────────────┘             │
│           │               │           │                     │
│           │               │           │                     │
│  ┌─────────────────┐     │  ┌─────────────────┐             │
│  │ Internet Gateway│     │  │ NAT Gateways    │             │
│  └─────────────────┘     │  └─────────────────┘             │
└─────────────────────────────────────────────────────────────┘
```

## 🚀 Quick Start

### Basic Usage

```hcl
module "vpc" {
  source = "github.com/jkudjo/terraform-aws-vpc-module"

  name_prefix = "my-app"
  vpc_cidr    = "10.0.0.0/16"
  
  availability_zones_count = 2
  enable_nat_gateway      = true
  
  tags = {
    Environment = "production"
    Project     = "my-application"
    Owner       = "DevOps Team"
  }
}
```

### Advanced Usage

```hcl
module "vpc" {
  source = "github.com/jkudjo/terraform-aws-vpc-module"

  name_prefix = "enterprise-app"
  vpc_cidr    = "172.16.0.0/16"
  
  availability_zones_count = 3
  enable_nat_gateway      = true
  enable_flow_log         = true
  
  flow_log_destination_type = "cloud-watch-logs"
  flow_log_log_format       = "$${version} $${account-id} $${interface-id} $${srcaddr} $${dstaddr} $${srcport} $${dstport} $${protocol} $${packets} $${bytes} $${windowstart} $${windowend} $${action} $${flow-log-status}"
  
  tags = {
    Environment = "production"
    Project     = "enterprise-application"
    Owner       = "Platform Team"
    CostCenter  = "Engineering"
    Compliance  = "SOC2"
  }
  
  public_subnet_tags = {
    Type = "Public"
    Tier = "Web"
  }
  
  private_subnet_tags = {
    Type = "Private"
    Tier = "Application"
  }
}
```

## 📖 Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name_prefix | Prefix for all resource names | `string` | `"terraform-vpc"` | no |
| vpc_cidr | CIDR block for VPC | `string` | `"10.0.0.0/16"` | no |
| availability_zones_count | Number of availability zones to use | `number` | `2` | no |
| enable_nat_gateway | Enable NAT Gateway for private subnets | `bool` | `true` | no |
| enable_dns_hostnames | Enable DNS hostnames in VPC | `bool` | `true` | no |
| enable_dns_support | Enable DNS support in VPC | `bool` | `true` | no |
| enable_flow_log | Enable VPC Flow Logs | `bool` | `false` | no |
| flow_log_destination_type | Type of flow log destination | `string` | `"cloud-watch-logs"` | no |
| tags | A map of tags to assign to the resources | `map(string)` | `{}` | no |
| public_subnet_tags | Additional tags for public subnets | `map(string)` | `{}` | no |
| private_subnet_tags | Additional tags for private subnets | `map(string)` | `{}` | no |

## 📤 Outputs

| Name | Description |
|------|-------------|
| vpc_id | ID of the VPC |
| vpc_arn | ARN of the VPC |
| vpc_cidr_block | CIDR block of the VPC |
| internet_gateway_id | ID of the Internet Gateway |
| public_subnet_ids | List of IDs of public subnets |
| private_subnet_ids | List of IDs of private subnets |
| nat_gateway_ids | List of IDs of the NAT Gateways |
| web_security_group_id | ID of the web security group |
| database_security_group_id | ID of the database security group |
| availability_zones | List of availability zones used |
| region | AWS region |

## 🔧 Examples

### Example 1: Basic VPC

```hcl
module "basic_vpc" {
  source = "github.com/jkudjo/terraform-aws-vpc-module"

  name_prefix = "basic"
  tags = {
    Environment = "development"
  }
}
```

### Example 2: High Availability VPC

```hcl
module "ha_vpc" {
  source = "github.com/jkudjo/terraform-aws-vpc-module"

  name_prefix                = "ha-production"
  availability_zones_count   = 3
  enable_nat_gateway        = true
  enable_flow_log           = true
  
  tags = {
    Environment = "production"
    HighAvailability = "true"
  }
}
```

### Example 3: Cost-Optimized VPC

```hcl
module "cost_optimized_vpc" {
  source = "github.com/jkudjo/terraform-aws-vpc-module"

  name_prefix              = "cost-optimized"
  availability_zones_count = 2
  enable_nat_gateway      = false  # Disable NAT to save costs
  
  tags = {
    Environment = "development"
    CostOptimized = "true"
  }
}
```

## 🛡️ Security Features

- **Network Segmentation**: Public and private subnets with proper routing
- **Security Groups**: Pre-configured security groups for web and database tiers
- **Flow Logs**: Optional network monitoring and security analysis
- **Best Practices**: Follows AWS Well-Architected Framework principles

## 💰 Cost Optimization

- **NAT Gateway Control**: Option to disable NAT gateways for cost savings
- **Multi-AZ Efficiency**: Distributes resources across availability zones
- **Resource Tagging**: Comprehensive tagging for cost allocation

## 🧪 Testing

This module includes comprehensive testing:

```bash
# Initialize Terraform
terraform init

# Validate configuration
terraform validate

# Plan deployment
terraform plan

# Apply configuration
terraform apply
```

## 🐳 Docker Usage

This module is also available as a Docker image for containerized environments:

### Using the Docker Image

```bash
# Pull the latest image
docker pull ghcr.io/jkudjo/terraform-aws-vpc-module:latest

# Run Terraform commands
docker run --rm -v $(pwd):/workspace -v ~/.aws:/root/.aws:ro \
  ghcr.io/jkudjo/terraform-aws-vpc-module:latest \
  terraform plan
```

### Using Docker Compose

```bash
# Plan deployment
docker-compose --profile plan up

# Apply configuration
docker-compose --profile apply up

# Destroy infrastructure
docker-compose --profile destroy up
```

### Building Locally

```bash
# Build the Docker image
docker build -t terraform-aws-vpc-module .

# Run with your configuration
docker run --rm -v $(pwd):/workspace -v ~/.aws:/root/.aws:ro \
  terraform-aws-vpc-module terraform plan
```

## 📚 Additional Resources

- [AWS VPC Documentation](https://docs.aws.amazon.com/vpc/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## 🤝 Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Philip Kumah Junior** - *DevOps Engineer*

- GitHub: [@jkudjo](https://github.com/jkudjo)
- LinkedIn: [Philip Kumah Junior](https://www.linkedin.com/in/philip-kumah-junior/)
- Portfolio: [VertaForge](https://vertaforge.com/contact)

## 🙏 Acknowledgments

- HashiCorp for Terraform
- AWS for cloud infrastructure
- The open-source community for inspiration and contributions

---

⭐ **If you found this module helpful, please give it a star!**
