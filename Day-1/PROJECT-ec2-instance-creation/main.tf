provider "aws" {
    region = "us-east-1"  # Set your desired AWS region
}

resource "aws_instance" "example" {
    ami           = "ami-0c55b159cbfafe1f0"  # Specify an appropriate AMI ID
    instance_type = "t2.micro"
}




============================================================================================

1️⃣ AMIs are region-specific
The same AMI ID does not work in all regions.
Example:
ami-0c55b159cbfafe1f0 might work in us-east-1
It will fail in us-west-2
2️⃣ AMIs can become outdated
Hardcoding AMI IDs is not best practice.
Instead, use a data source to fetch the latest AMI.

data "aws_ami" "amazon_linux" {
  most_recent = true

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  owners = ["amazon"]
}

resource "aws_instance" "example" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"
}
