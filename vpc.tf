# ---------- Hub VPC ----------
resource "aws_vpc" "hub" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "hub-vpc"
  }
}

resource "aws_subnet" "hub_public" {
  vpc_id                  = aws_vpc.hub.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "us-east-1a"
  map_public_ip_on_launch = true

  tags = {
    Name = "hub-public"
  }
}

resource "aws_subnet" "hub_private" {
  vpc_id            = aws_vpc.hub.id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "hub-private"
  }
}

resource "aws_internet_gateway" "hub" {
  vpc_id = aws_vpc.hub.id

  tags = {
    Name = "hub-igw"
  }
}

# ---------- Spoke VPCs ----------
resource "aws_vpc" "spoke1" {
  cidr_block = "10.1.0.0/16"

  tags = {
    Name = "spoke1-vpc"
  }
}

resource "aws_subnet" "spoke1_private" {
  vpc_id            = aws_vpc.spoke1.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "spoke1-private"
  }
}

resource "aws_vpc" "spoke2" {
  cidr_block = "10.2.0.0/16"

  tags = {
    Name = "spoke2-vpc"
  }
}

resource "aws_subnet" "spoke2_private" {
  vpc_id            = aws_vpc.spoke2.id
  cidr_block        = "10.2.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "spoke2-private"
  }
}
