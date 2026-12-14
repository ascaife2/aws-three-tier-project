# Public Subnets

resource "aws_subnet" "public-sub1" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.1.0/24"
  availability_zone = "us-east-1a"


  tags = {
    Name = "public-sub1"
  }
}

resource "aws_subnet" "public-sub2" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.2.0/24"
  availability_zone = "us-east-1b"


  tags = {
    Name = "public-sub2"
  }
}

resource "aws_subnet" "public-sub3" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.3.0/24"
  availability_zone = "us-east-1c"


  tags = {
    Name = "public-sub3"
  }
}

# Private Subnets - Application Tier/Layer

resource "aws_subnet" "private-app1" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.11.0/24"
  availability_zone = "us-east-1a"


  tags = {
    Name = "private-app1"
  }
}

resource "aws_subnet" "private-app2" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.12.0/24"
  availability_zone = "us-east-1b"


  tags = {
    Name = "private-app2"
  }
}

resource "aws_subnet" "private-app3" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.13.0/24"
  availability_zone = "us-east-1c"


  tags = {
    Name = "private-app3"
  }
}

# Private Subnets - Data Tier/Layer

resource "aws_subnet" "private-db-primary" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.21.0/24"
  availability_zone = "us-east-1a"


  tags = {
    Name = "private-db-primary"
  }
}

resource "aws_subnet" "private-data-dr1" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.22.0/24"
  availability_zone = "us-east-1b"


  tags = {
    Name = "private-data-dr1"
  }
}

resource "aws_subnet" "private-data-dr2" {
  vpc_id            = aws_vpc.project-vpc01.id
  cidr_block        = "10.100.23.0/24"
  availability_zone = "us-east-1c"


  tags = {
    Name = "private-data-dr2"
  }
}