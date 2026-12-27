# data reource block 
data "aws_ami" "Get-ami" {
  most_recent = true
  owners      = ["973714476881"]
  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]

  }

  filter {
    name   = "root-device-type"
    values = ["EBS"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

}

output "ami-id"{
    value=data.aws_ami.Get-ami.id

}