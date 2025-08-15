resource "aws_instance" "utc_dev" {
  ami = "ami-0195204d5dce06d99"
  #availability_zone = "us-east-1a"
  instance_type = "t2.micro"
  key_name      = "utc-key"

  user_data = file("install.sh")

  associate_public_ip_address = true

  subnet_id              = aws_subnet.pub_sub1.id
  vpc_security_group_ids = [aws_security_group.webserver_sg.id]
  # security_groups = [aws_security_group.instance_sg.name]


  tags = {
    Name = "Dev"
  }
}
