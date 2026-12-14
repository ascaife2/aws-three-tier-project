# Regional NAT Gateway for us-east-1 Auto Mode

resource "aws_nat_gateway" "regional-nat" {
  vpc_id            = aws_vpc.project-vpc01.id
  availability_mode = "regional"
  connectivity_type = "public"

  tags = {
    Name = "regional-nat"
  }

  depends_on = [aws_internet_gateway.project-igw]
}