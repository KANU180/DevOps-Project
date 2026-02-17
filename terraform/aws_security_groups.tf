resource "aws_security_group" "allow_all" {
  name        = "allow_alltraffic"
  description = "Allow all TLS inbound traffic"
  vpc_id      = aws_vpc.vpc_1.id

  ingress {
    description      = "Allow All Traffic"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  tags = {
    Name = "allow_alltraffic"
  }
}