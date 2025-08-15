#Create VPC

resource "aws_vpc" "utc_app1" {
  cidr_block           = "172.120.0.0/16"
  instance_tenancy     = "default"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "main"
  }
}

#Creating Internet Gateway

resource "aws_internet_gateway" "dev_wdp_igw" {
  vpc_id = aws_vpc.utc_app1.id

  tags = {
    Name = "dev-wdp-igw"
  }
}