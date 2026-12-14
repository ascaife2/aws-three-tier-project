resource "aws_internet_gateway" "project-igw" {
  vpc_id = aws_vpc.project-vpc01.id

  tags = {
    Name = "project-IGW"


  }
}
