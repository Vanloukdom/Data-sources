Data sources
============
Data sources allow you to fetch data from outside of Terraform, or from another Terraform configuration. This can be used to reference information that is not managed by Terraform, or to reference information from another Terraform configuration.
In this example, we will use the `aws_instance` data source to fetch information about an existing EC2 instance. We will then output the public IP address of that instance.
```hcl
provider "aws" {
  region = "eu-west-3"
}
resource "aws_instance" "ec2_example" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  tags = {
    Name = "Terraform EC2"
   }
}
data "aws_instance" "myawsinstance" {
    instance_id = "i-083fd727638b77355"
     depends_on = [
       aws_instance.ec2_example
     ]
}
```
```hcl
output "fetched_info_from_aws" {
   value = data.aws_instance.myawsinstance.public_ip
}
```
In this example, we have created an EC2 instance using the `aws_instance` resource. We have then used the `aws_instance` data source to fetch information about that instance using its `instance_id`. Finally, we have output the public IP address of that instance using an output variable.
