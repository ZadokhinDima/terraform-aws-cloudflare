resource "aws_route53_zone" "internal" {
  name = "internal.dmytroz.pp.ua"
}

resource "aws_route53_record" "web" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "web.internal.dmytroz.pp.ua"
  type    = "A"
  ttl     = 300
  records = [aws_instance.web_server.public_ip]
}

resource "aws_route53_record" "app" {
  zone_id = aws_route53_zone.internal.zone_id
  name    = "app.internal.dmytroz.pp.ua"
  type    = "A"
  ttl     = 300
  records = [aws_instance.app.public_ip]
}
