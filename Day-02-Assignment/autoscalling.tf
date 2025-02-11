resource "aws_launch_template" "lt" {
  name          = "lt-${var.owner}"
  image_id      = "ami-0c55b159cbfafe1f0"
  instance_type = var.instance_type

  user_data = filebase64("${path.module}/userdata.sh")
}

resource "aws_autoscaling_group" "asg" {
  vpc_zone_identifier = aws_subnet.public[*].id
  desired_capacity    = 2
  min_size            = 1
  max_size            = 2

  launch_template {
    id      = aws_launch_template.lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tg.arn]
}