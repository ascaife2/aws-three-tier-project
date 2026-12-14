# terraform {
#   backend "s3" {
#     bucket       = "my-company-three-tier-terraform-state-2026"
#     key          = "three-tier/production/terraform.tfstate"
#     region       = "us-east-1"
#     encrypt      = true
#     use_lockfile = true
#   }
# }
