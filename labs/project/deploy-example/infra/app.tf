# The way in: internet -> load balancer -> servers. Each security group opens one port, to the part in front of it.
resource "aws_security_group" "alb" {
  name        = "${var.prefix}-alb-sg"
  description = "HTTP from the internet"
  vpc_id      = aws_vpc.main.id
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_security_group" "app" {
  name        = "${var.prefix}-app-sg"
  description = "The app's port, from the load balancer only"
  vpc_id      = aws_vpc.main.id
  ingress {
    from_port       = 5000
    to_port         = 5000
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_lb" "app" {
  name               = "${var.prefix}-alb"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb.id]
  subnets            = aws_subnet.public[*].id
}

resource "aws_lb_target_group" "app" {
  name                 = "${var.prefix}-tg"
  port                 = 5000
  protocol             = "HTTP"
  vpc_id               = aws_vpc.main.id
  deregistration_delay = 30
  health_check {
    path                = "/health"
    interval            = 15
    healthy_threshold   = 2
    unhealthy_threshold = 3
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app.arn
  port              = 80
  protocol          = "HTTP"
  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }
}

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

resource "aws_launch_template" "app" {
  name                   = "${var.prefix}-app"
  image_id               = data.aws_ssm_parameter.al2023.value
  instance_type          = "t2.micro"
  vpc_security_group_ids = [aws_security_group.app.id]
  iam_instance_profile {
    name = "LabInstanceProfile" # exists in every Learner Lab: you cannot create a role of your own
  }
  metadata_options {
    http_tokens                 = "required"
    http_put_response_hop_limit = 2 # one step more than usual, so the container can ask for the role's keys too
  }
  # replace(): Git on Windows gives the file Windows line endings, and Linux cannot start a script that has them.
  user_data = base64encode(replace(templatefile("${path.module}/user-data.sh", {
    image    = var.image
    registry = split("/", var.image)[0]
    table    = aws_dynamodb_table.items.name
  }), "\r\n", "\n"))
}

resource "aws_autoscaling_group" "app" {
  name                      = "${var.prefix}-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 3
  vpc_zone_identifier       = aws_subnet.app[*].id
  target_group_arns         = [aws_lb_target_group.app.arn]
  health_check_type         = "ELB"
  health_check_grace_period = 240
  launch_template {
    id      = aws_launch_template.app.id
    version = aws_launch_template.app.latest_version
  }
  # A new image tag makes a new template version, and the group then replaces its servers one after the other.
  instance_refresh {
    strategy = "Rolling"
    preferences {
      min_healthy_percentage = 50
    }
  }
  tag {
    key                 = "Name"
    value               = "${var.prefix}-api"
    propagate_at_launch = true
  }
  tag {
    key                 = "Project"
    value               = var.prefix
    propagate_at_launch = true
  }
  # A server needs the way out to ECR when it starts.
  depends_on = [aws_nat_gateway.main, aws_route_table_association.app]
}
