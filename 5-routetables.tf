# Public Route Table
resource "aws_route_table" "public-rtb" {
  vpc_id = aws_vpc.project-vpc01.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.project-igw.id
  }

  tags = {
    Name = "public-rtb"
  }
}

# Private App-Tier Route Tables

resource "aws_route_table" "private-app-rtb1" {
  vpc_id = aws_vpc.project-vpc01.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.regional-nat.id
  }

  tags = {
    Name = "private-app-rtb1"
  }
}

resource "aws_route_table" "private-app-rtb2" {
  vpc_id = aws_vpc.project-vpc01.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.regional-nat.id
  }

  tags = {
    Name = "private-app-rtb2"
  }
}

resource "aws_route_table" "private-app-rtb3" {
  vpc_id = aws_vpc.project-vpc01.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.regional-nat.id
  }

  tags = {
    Name = "private-app-rtb3"
  }
}

# Private Data-Tier Route Tables

resource "aws_route_table" "private-data-rtb1" {
  vpc_id = aws_vpc.project-vpc01.id

  tags = {
    Name = "private-database-rtb1"
  }
}

# Public Route Table Association

resource "aws_route_table_association" "public-1" {
  subnet_id      = aws_subnet.public-sub1.id
  route_table_id = aws_route_table.public-rtb.id
}

resource "aws_route_table_association" "public-2" {
  subnet_id      = aws_subnet.public-sub2.id
  route_table_id = aws_route_table.public-rtb.id
}

resource "aws_route_table_association" "public-3" {
  subnet_id      = aws_subnet.public-sub3.id
  route_table_id = aws_route_table.public-rtb.id
}

# Private App Tier Route Table Association

resource "aws_route_table_association" "private-app-1" {
  subnet_id      = aws_subnet.private-app1.id
  route_table_id = aws_route_table.private-app-rtb1.id
}

resource "aws_route_table_association" "private-app-2" {
  subnet_id      = aws_subnet.private-app2.id
  route_table_id = aws_route_table.private-app-rtb2.id
}

resource "aws_route_table_association" "private-app-3" {
  subnet_id      = aws_subnet.private-app3.id
  route_table_id = aws_route_table.private-app-rtb3.id
}

# Private Data Tier Route Table Association

resource "aws_route_table_association" "private-data-primary" {
  subnet_id      = aws_subnet.private-db-primary.id
  route_table_id = aws_route_table.private-data-rtb1.id
}

resource "aws_route_table_association" "private-data-dr1" {
  subnet_id      = aws_subnet.private-data-dr1.id
  route_table_id = aws_route_table.private-data-rtb1.id
}

resource "aws_route_table_association" "private-data-dr2" {
  subnet_id      = aws_subnet.private-data-dr2.id
  route_table_id = aws_route_table.private-data-rtb1.id
}