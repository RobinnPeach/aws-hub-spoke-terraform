# ---------- Test network interfaces ----------
resource "aws_network_interface" "spoke1_test" {
  subnet_id       = aws_subnet.spoke1_private.id
  private_ips     = ["10.1.1.10"]
  security_groups = [aws_security_group.spoke1_test.id]

  tags = {
    Name = "spoke1-test-eni"
  }
}

resource "aws_network_interface" "spoke2_test" {
  subnet_id       = aws_subnet.spoke2_private.id
  private_ips     = ["10.2.1.10"]
  security_groups = [aws_security_group.spoke2_test.id]

  tags = {
    Name = "spoke2-test-eni"
  }
}