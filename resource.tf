resource "aws_instance" "example" {
  ami           = "ami-09c813fb71547fc4f"
  instance_type = "t3.micro"

  tags = {
    Name = "My"
  }
}

resource "aws_security_group" "allow-all" {
 name = "newsg"

  egress {
    from_port        = 0 # from port 0 to port 0 means all ports
    to_port          = 0
    protocol         = "-1" # -1 menas all protocols
    cidr_blocks      = ["0.0.0.0/0"]
    # not required
  }

   ingress{
    from_port        = 0 # from port 0 to port 0 means all ports
    to_port          = 0
    protocol         = "-1" # -1 menas all protocols
    cidr_blocks      = ["0.0.0.0/0"]
    # not required
  }
  tags ={
    name = "hello"# But in AWS, tags are case-sensitive — the tag key must be “Name” (with a capital “N”)
  }

}