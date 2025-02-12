
resource "aws_autoscaling_group" "asg" {
  vpc_zone_identifier = aws_subnet.public[*].id
  desired_capacity    = 1
  min_size            = 1
  max_size            = 2

  launch_template {
    id      = aws_launch_template.ec2_template.id
    version = "$Latest"
  }


  target_group_arns = [aws_lb_target_group.tg.arn]

  lifecycle {
    ignore_changes = [tag]
  }
}