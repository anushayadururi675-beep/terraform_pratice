provider "aws" {
    region = "us-east-1"  # Set your desired AWS region
}

resource "aws_instance" "shirisha" {
    ami           = "ami-0864a011ed449f3f0"  # Specify an appropriate AMI ID
    instance_type = "t2.micro"
    subnet_id = aws_subnet.example.id
}
resource "aws_vpc" "anudeep" {
  cidr_block = "172.16.0.0/16"
  }
resource "aws_subnet" "example" {
  vpc_id            = aws_vpc.anudeep.id
  cidr_block        = "172.16.10.0/24"
  availability_zone = "us-east-1a"
}
