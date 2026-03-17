include "root" {
  path   = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../infra-modules/ec2"
}

dependency "vpc" {
  config_path = "../../../infra-live/prod/vpc"
}

inputs = {
    ami = "ami-0220d79f3f480ecf5"
    subnet_id = dependency.vpc.outputs.name
    ec2_tags = {
        Name = "Terra-grunt-prod"
    }
    
}