#vpc create
resource "aws_vpc" "vpc-1" {
  cidr_block       = "10.0.0.0/16"
  tags = {
    Name = "vpc-1"
  }
}

#public subnet
resource "aws_subnet" "public-subnet1" {
  vpc_id     = aws_vpc.vpc-1.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "public-subnet1"
  }
}

#privtae subnet
resource "aws_subnet" "private-subnet1" {
  vpc_id     = aws_vpc.vpc-1.id
  
  cidr_block = "10.0.2.0/24"


  tags = {
    Name = "privatesubnet-1"
  }
}

#internet gateway
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc-1.id

  tags = {
    Name = "igw-1"
  }
}

#route table
resource "aws_route_table" "route-1" {
  vpc_id = aws_vpc.vpc-1.id


tags = {
    Name = "route-1"
  }
}

resource "aws_route_table_association" "a" {
  subnet_id      = aws_subnet.public-subnet1.id
  route_table_id = aws_route_table.route-1.id
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.private-subnet1.id
  route_table_id = aws_route_table.route-1.id
}

resource "aws_route" "route-1" {
  route_table_id         = aws_route_table.route-1.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.gw.id
}

#security group
resource "aws_security_group" "sg-1" {
  name        = "my-security-group-1"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.vpc-1.id
}

resource "aws_vpc_security_group_ingress_rule" "sg-1" {
  security_group_id = aws_security_group.sg-1.id
  from_port         = 22
  to_port           = 22
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

resource "aws_vpc_security_group_ingress_rule" "sg-1-http" {
  security_group_id = aws_security_group.sg-1.id
  from_port         = 80
  to_port           = 80
  ip_protocol       = "tcp"
  cidr_ipv4         = "0.0.0.0/0"
}

# Create EC2 Instance

resource "aws_instance" "my_ec2" {
  ami                         = "ami-07300d93018670078"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public-subnet1.id
  vpc_security_group_ids      = [aws_security_group.sg-1.id]
  associate_public_ip_address = true

  tags = {
    Name = "Terraform-EC2"
  }
}