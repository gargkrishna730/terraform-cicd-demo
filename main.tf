module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"

  name = "single-instance"

  instance_type = "t3.micro"
  key_name      = "testvm"
  monitoring    = false
  subnet_id     = var.subnet_id

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}