resource "aws_instance" "main" {
  ami           = data.aws_ami.joindevops.id
  instance_type = var.instance_Type 
  vpc_security_group_ids = var.sg_ids    # not same for all instance user must pass.

  tags = merge (
    var.ec2_tags ,   # can override
    local.common-tags,   # no one should override  so name is fixed.
    {
     Name = " ${var.project}-${var.env}-${var.component}"   # robosho-dev-mongodb
    }
  )
}
