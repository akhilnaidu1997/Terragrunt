resource "aws_instance" "name" {
    ami = var.ami
    instance_type = "t2.micro"
    subnet_id = var.subnet_id
    

    tags = var.ec2_tags
  
}