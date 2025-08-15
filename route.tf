resource "aws_route_table" "route1" {
  vpc_id = aws_vpc.utc_app1.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev_wdp_igw.id
  }

  route {
    cidr_block = "172.120.0.0/16"
    gateway_id = "local"
  }


}

resource "aws_route_table" "route2" {
  vpc_id = aws_vpc.utc_app1.id

  route {
    cidr_block = "172.120.0.0/16"
    gateway_id = "local"
  }

}

#Route table association with the subnets
resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.pub_sub1.id
  route_table_id = aws_route_table.route1.id
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.pub_sub2.id
  route_table_id = aws_route_table.route1.id
}

resource "aws_route_table_association" "c" {
  subnet_id      = aws_subnet.private_sub1.id
  route_table_id = aws_route_table.route2.id
}

resource "aws_route_table_association" "d" {
  subnet_id      = aws_subnet.private_sub2.id
  route_table_id = aws_route_table.route2.id
}

