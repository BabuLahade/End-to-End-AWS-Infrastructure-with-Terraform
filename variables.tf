variable "vpc_cidr" {
    default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
    default = "10.0.1.0/24"
}

variable "availability_zone"{
    default = "eu-north-1a"
}

variable "instance_type" {
    default = "t3.micro"
}

variable "key_name" {
    description = "EC2 key pair name "
}

variable "allowed_ssh_cidr"{
    description = "allowed ssh cidr "
    default = "0.0.0.0/0"
}