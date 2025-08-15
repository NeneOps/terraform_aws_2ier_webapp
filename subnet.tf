# Creating the various Subnets

#Starting with the public Subnet

resource "aws_subnet" "pub_sub1" {
  vpc_id     = aws_vpc.utc_app1.id
  cidr_block = "172.120.1.0/24"

  tags = {
    Name = "Public_sub1"
  }
}

resource "aws_subnet" "pub_sub2" {
  vpc_id     = aws_vpc.utc_app1.id
  cidr_block = "172.120.2.0/24"

  tags = {
    Name = "Public_sub2"
  }
}

# Creating the private Subnets
resource "aws_subnet" "private_sub1" {
  vpc_id     = aws_vpc.utc_app1.id
  cidr_block = "172.120.3.0/24"

  tags = {
    Name = "Private_sub1"
  }
}

resource "aws_subnet" "private_sub2" {
  vpc_id     = aws_vpc.utc_app1.id
  cidr_block = "172.120.4.0/24"

  tags = {
    Name = "Private_sub2"
  }
}

