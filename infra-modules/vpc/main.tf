resource "aws_vpc" "main" {
    cidr_block = var.cidr
    instance_tenancy = "default"
    enable_dns_hostnames = true

    tags = var.vpc_tags
}

resource "aws_subnet" "main" {
    cidr_block = var.subnet_cidr
    vpc_id = aws_vpc.main.id

    tags = var.subnet_tags
  
}