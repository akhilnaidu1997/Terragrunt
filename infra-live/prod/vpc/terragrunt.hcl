include "root" {
  path   = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../infra-modules/vpc"
}

inputs = {
    cidr = "172.167.0.0/16"
    subnet_cidr = "172.167.2.0/24"
    vpc_tags = {
        Name = "Terra-grunt-prod"
    }

    subnet_tags = {
        Name = "Terra-grunt-prod"
    }
}