#optional 
variable "instance_Type"{
    type=string
    default = "t3.micro"

}

variable "sg_ids"{
    type = list
    

}
variable "project"{
    type=string
   

}
variable "env"{
    type=string
    

}

variable "component"{
    type=string         #roboshop-dev-mogodb
    

}
variable "ec2_tags"{
    default ={}   # user can pass extra if want
}