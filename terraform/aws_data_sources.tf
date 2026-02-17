data "aws_ami" "amazon_linux_x86" {
  most_recent      = true

  filter {
    name   = "name"
    values = ["amzn2-ami-kernel-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}