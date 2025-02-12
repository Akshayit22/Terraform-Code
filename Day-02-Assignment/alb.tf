resource "aws_lb" "main" {
  name               = "alb-${var.owner}"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets            = aws_subnet.public[*].id

  tags = {
    Name = "alb-${var.owner}"
  }

  lifecycle {
    ignore_changes = [tags]
  }
}

resource "aws_lb_target_group" "tg" {
  name     = "tg-${var.owner}"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.main.id

  lifecycle {
    ignore_changes = [tags]
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }
}