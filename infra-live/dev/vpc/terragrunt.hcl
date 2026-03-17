include "root" {
  path   = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../infra-modules/vpc"
}

inputs = {
    cidr = "172.168.0.0/16"
    subnet_cidr = "172.168.1.0/24"
    vpc_tags = {
        Name = "Terra-grunt"
    }

    subnet_tags = {
        Name = "Terra-grunt"
    }
}