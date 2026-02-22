provider "aws" {
  region                   = "eu-west-3"
}

terraform {
  backend "s3" {
    bucket = "my-terraform-project-terraform-state-127214177486"
    key    = "my-terraform-project-terraform-locks"
    region = "eu-west-3"
    profile = "default"
  }
}

resource "aws_instance" "ec2_example" {

   ami           = "ami-0c5c1b3399d21cdc6"
   instance_type =  "t2.micro"

   tags = {
           Name = "Terraform EC2"
   }
}

data "aws_instance" "myawsinstance" {
    # filter {
     # name = "tag:Name"
      # values = ["Terraform EC2"]
    # }
      instance_id = "i-083fd727638b77355"
     depends_on = [
       aws_instance.ec2_example
     ]
}

