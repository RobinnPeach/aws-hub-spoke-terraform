# ---------- Route tables ----------
resource "aws_route_table" "hub" {
  vpc_id = aws_vpc.hub.id

  route {
    cidr_block         = "10.0.0.0/8"
    transit_gateway_id = aws_ec2_transit_gateway.main.id
  }

  tags = {
    Name = "hub-rt"
  }

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.hub]
}

resource "aws_route_table" "spoke1" {
  vpc_id = aws_vpc.spoke1.id

  route {
    cidr_block         = "10.0.0.0/8"
    transit_gateway_id = aws_ec2_transit_gateway.main.id
  }

  tags = {
    Name = "spoke1-rt"
  }

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.spoke1]
}

resource "aws_route_table" "spoke2" {
  vpc_id = aws_vpc.spoke2.id

  route {
    cidr_block         = "10.0.0.0/8"
    transit_gateway_id = aws_ec2_transit_gateway.main.id
  }

  tags = {
    Name = "spoke2-rt"
  }

  depends_on = [aws_ec2_transit_gateway_vpc_attachment.spoke2]
}

resource "aws_route_table_association" "hub" {
  subnet_id      = aws_subnet.hub_private.id
  route_table_id = aws_route_table.hub.id
}

resource "aws_route_table_association" "spoke1" {
  subnet_id      = aws_subnet.spoke1_private.id
  route_table_id = aws_route_table.spoke1.id
}

resource "aws_route_table_association" "spoke2" {
  subnet_id      = aws_subnet.spoke2_private.id
  route_table_id = aws_route_table.spoke2.id
}
