# ---------- Transit Gateway ----------
resource "aws_ec2_transit_gateway" "main" {
  description = "hub-and-spoke transit gateway"

  tags = {
    Name = "main-tgw"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "hub" {
  transit_gateway_id = aws_ec2_transit_gateway.main.id
  vpc_id             = aws_vpc.hub.id
  subnet_ids         = [aws_subnet.hub_private.id]

  tags = {
    Name = "hub-attachment"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "spoke1" {
  transit_gateway_id = aws_ec2_transit_gateway.main.id
  vpc_id             = aws_vpc.spoke1.id
  subnet_ids         = [aws_subnet.spoke1_private.id]

  tags = {
    Name = "spoke1-attachment"
  }
}

resource "aws_ec2_transit_gateway_vpc_attachment" "spoke2" {
  transit_gateway_id = aws_ec2_transit_gateway.main.id
  vpc_id             = aws_vpc.spoke2.id
  subnet_ids         = [aws_subnet.spoke2_private.id]

  tags = {
    Name = "spoke2-attachment"
  }
}
