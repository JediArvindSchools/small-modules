
provider "aws" {
  region = "eu-west-2"
}

data "aws_vpc" "default" {
  default = true 
}

data "aws_subnets" "default" {
  filter {
    name = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}


module "alb" {
  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/networking/alb?ref=main"
  subnet_ids = data.aws_subnets.default.ids
  vpc_id = data.aws_vpc.default.id
  alb_name = "hello-world-${var.environment}"

}



module "asg" {

  source = "git::https://github.com/JediArvindSchools/small-modules.git//modules/cluster/asg-rolling-deploy?ref=main"
  cluster_name = "hello-world-${var.environment}"
  instance_type = "t3.micro"
  min_size = 1
  max_size = 1
  enable_autoscaling = true 
  subnet_ids = data.aws_subnets.default.ids 
  target_group_arns = [aws_lb_target_group.asg.arn]
  health_check_type = "ELB"
  user_data =  base64encode(templatefile( "${path.module}/user-data.sh", {
      server_port = var.server_port
  }))

  custom_tags = {
    "Deity" = "Lalitha"
    "Owner" = "team-foo"
    "ManagedBy" = "terraform"
    "Name" = "terraform-asg-example"
  }

}


resource "aws_lb_target_group" "asg" {

  name = "hello-world-${var.environment}"
  port = var.server_port
  protocol = "HTTP"
  vpc_id = data.aws_vpc.default.id

  health_check {
    path = "/"
    protocol = "HTTP"
    matcher = "200"
    interval = 15 
    timeout = 3
    healthy_threshold = 2
    unhealthy_threshold = 2
  }
}

resource "aws_lb_listener_rule" "asg" {
  
  listener_arn =    module.alb.alb_http_listener_arn
  priority = 100
  condition {
    path_pattern {
      values = ["*"]
    }
  }

  action {
    type = "forward"
    target_group_arn = aws_lb_target_group.asg.arn
  }
}


