resource "aws_vpc" "name" {
  tags = {
    Name = var.vpc_name
  }
  cidr_block = var.vpc_cidr
}

resource "aws_subnet" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name = "${var.vpc_name}-subnet1"
  }
  cidr_block = var.subnet_cidr
}

resource "aws_internet_gateway" "name" {
  vpc_id = aws_vpc.name.id
  tags = {
    Name = "${var.vpc_name}-igw"
  }
}

resource "aws_default_route_table" "name" {
  tags = {
    Name = "${var.vpc_name}-default-rt"
  }
  default_route_table_id = aws_vpc.name.default_route_table_id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.name.id
  }
}
