provider "aws" {
  region = "ap-south-1"
}

# in data we will specify property and there data ex: ami = ubuntu
data "aws_ami" "ubuntu" {
  most_recent = true
  provider    = aws
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

}

resource "aws_instance" "terraform_instance" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform Instance"
  }
}