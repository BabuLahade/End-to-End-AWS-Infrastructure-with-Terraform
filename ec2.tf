# security group 

resource "aws_security_group" "ec2_sg" {
    name = "terraform-ec2-sg"
    description= " allow ssh and http"
    vpc_id = aws_vpc.main.id

    # inbound rules 
    ingress{
        description = "allow ssh"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = [var.allowed_ssh_cidr]
    }

    ingress{
        description = "allow http"
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    # outboun rules
    egress{
       
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Nmae = "terraform-ec2-sg"

    }
    
}

# EC2 instance

resource "aws_instance" "web"{
    instance_type = var.instance_type
    subnet_id = aws_subnet.public.id
    ami = "ami-0fa91bc90632c73c9"
    vpc_security_group_ids = [aws_security_group.ec2_sg.id]
    key_name = var.key_name
    associate_public_ip_address = true

    user_data = <<-EOF
                #!/bin/bash
                set -xe
                apt update -y
                apt install -y nginx
                systemctl enable nginx
                systemctl start nginx
                echo "<h1>TERRAFORM EC2 WITH NGINX</h1>" > /var/www/html/index.html
                EOF

    tags = {
        Name = "terraform-ec2"
    }
}