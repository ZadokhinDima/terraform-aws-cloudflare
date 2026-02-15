resource "aws_instance" "web_server" {
  ami                    = "ami-02e70da87e10e9324"
  instance_type          = "t3.micro"
  key_name               = "macbook-air-dimaster"
  vpc_security_group_ids = [aws_security_group.web_server.id]

  tags = {
    Name = "Web server"
  }
}

resource "aws_instance" "app" {
  ami                    = "ami-02e70da87e10e9324"
  instance_type          = "t3.micro"
  key_name               = "macbook-air-dimaster"
  vpc_security_group_ids = [aws_security_group.app.id]

  tags = {
    Name = "Application server"
  }
}

output "web-server-public-ip" {
  value = aws_instance.web_server.public_ip
}

output "app-public-ip" {
  value = aws_instance.app.public_ip
}
