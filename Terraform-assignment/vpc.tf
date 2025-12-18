# Aliased provider for VPC resources
provider "aws" {
  alias  = "vpc"
  region = "ap-south-1"
}

# -------------------- VPC --------------------
resource "aws_vpc" "my_vpc" {
  provider   = aws.vpc
  cidr_block = var.vpc_cidr

  tags = {
    Name = "My-VPC"
  }
}

# -------------------- Public Subnet 1 --------------------
resource "aws_subnet" "public_subnet_1" {
  provider                = aws.vpc
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.public_subnet_1_cidr
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1a"

  tags = {
    Name = "Public-Subnet-1"
  }
}

# -------------------- Public Subnet 2 --------------------
resource "aws_subnet" "public_subnet_2" {
  provider                = aws.vpc
  vpc_id                  = aws_vpc.my_vpc.id
  cidr_block              = var.public_subnet_2_cidr
  map_public_ip_on_launch = true
  availability_zone       = "ap-south-1b"

  tags = {
    Name = "Public-Subnet-2"
  }
}

# -------------------- Private Subnet --------------------
resource "aws_subnet" "private_subnet" {
  provider          = aws.vpc
  vpc_id            = aws_vpc.my_vpc.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = "ap-south-1a"

  tags = {
    Name = "Private-Subnet"
  }
}

# -------------------- Internet Gateway --------------------
resource "aws_internet_gateway" "igw" {
  provider = aws.vpc
  vpc_id   = aws_vpc.my_vpc.id

  tags = {
    Name = "My-Internet-Gateway"
  }
}

# -------------------- Public Route Table --------------------
resource "aws_route_table" "public_rt" {
  provider = aws.vpc
  vpc_id   = aws_vpc.my_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "Public-RT"
  }
}

# -------------------- Route Table Associations --------------------
resource "aws_route_table_association" "public_assoc_1" {
  provider       = aws.vpc
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_assoc_2" {
  provider       = aws.vpc
  subnet_id      = aws_subnet.public_subnet_2.id
  route_table_id = aws_route_table.public_rt.id
}

