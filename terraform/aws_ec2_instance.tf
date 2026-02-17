resource "aws_instance" "weserver" {
  ami                       = data.aws_ami.amazon_linux_x86.id
  instance_type             = var.aws_ec2_instance_type
  key_name                  = aws_key_pair.ec2_key.key_name
  subnet_id                 = aws_subnet.subnet_1.id
  vpc_security_group_ids    = [aws_security_group.allow_all.id] 

  tags = {
    Name = var.aws_ec2_instance_name
  }
}